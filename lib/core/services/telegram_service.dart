import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/database/app_database.dart';
import '../../domain/models/inventory_models.dart';
import '../../domain/models/sales_models.dart';
import '../constants/app_constants.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';
import '../utils/product_images_codec.dart';
import 'media_storage_service.dart';
import 'whatsapp_service.dart';

/// Configuración local segura de la integración con Telegram.
class TelegramSettings {
  const TelegramSettings({
    this.enabled = false,
    this.botToken = '',
    this.adminChatId = '',
    this.catalogChatId = '',
    this.notifySales = true,
    this.autoSendBackup = false,
  });

  final bool enabled;
  final String botToken;
  final String adminChatId;
  final String catalogChatId;
  final bool notifySales;
  final bool autoSendBackup;

  bool get hasCredentials =>
      botToken.trim().isNotEmpty && adminChatId.trim().isNotEmpty;

  bool get isBotReady => enabled && hasCredentials;

  /// Chat o canal donde se publicará el catálogo/productos (si queda vacío usa
  /// el chat personal/admin configurado).
  String get effectiveCatalogChatId =>
      catalogChatId.trim().isNotEmpty ? catalogChatId.trim() : adminChatId.trim();

  TelegramSettings copyWith({
    bool? enabled,
    String? botToken,
    String? adminChatId,
    String? catalogChatId,
    bool? notifySales,
    bool? autoSendBackup,
  }) {
    return TelegramSettings(
      enabled: enabled ?? this.enabled,
      botToken: botToken ?? this.botToken,
      adminChatId: adminChatId ?? this.adminChatId,
      catalogChatId: catalogChatId ?? this.catalogChatId,
      notifySales: notifySales ?? this.notifySales,
      autoSendBackup: autoSendBackup ?? this.autoSendBackup,
    );
  }
}

class TelegramResult {
  const TelegramResult({
    required this.ok,
    required this.message,
    this.botUsername,
  });

  final bool ok;
  final String message;
  final String? botUsername;
}

class TelegramDetectedChat {
  const TelegramDetectedChat({
    required this.chatId,
    required this.title,
    required this.type,
  });

  final String chatId;
  final String title;
  final String type;
}

/// Servicio completo de integración con Telegram para Compra Clara:
/// - **Bot API (HTTP directo a `api.telegram.org`)**:
///   1) Backups `.zip` directos al chat/canal privado (nube gratis hasta 50 MB).
///   2) Publicación de Catálogo PDF 9:16 y productos (foto o álbum) al canal/grupo.
///   3) Alertas automáticas para el dueño (ventas, abonos y resumen diario).
/// - **Telegram Asistido (`t.me`)**:
///   4) Abrir chat directo con clientes individuales para ventas y cobros.
class TelegramService {
  TelegramService({
    FlutterSecureStorage? storage,
    http.Client? httpClient,
    bool inMemoryOnly = false,
  })  : _storage = inMemoryOnly ? null : (storage ?? const FlutterSecureStorage()),
        _http = httpClient ?? http.Client();

  static const _kEnabled = 'compraclara_tg_enabled';
  static const _kBotToken = 'compraclara_tg_bot_token';
  static const _kAdminChatId = 'compraclara_tg_admin_chat_id';
  static const _kCatalogChatId = 'compraclara_tg_catalog_chat_id';
  static const _kNotifySales = 'compraclara_tg_notify_sales';
  static const _kAutoBackup = 'compraclara_tg_auto_backup';
  static const int _maxTelegramFileBytes = 50 * 1024 * 1024; // 50 MB Bot API

  final FlutterSecureStorage? _storage;
  final http.Client _http;
  final Map<String, String> _memFallback = {};

  Future<String?> _read(String key) async {
    if (_storage == null) return _memFallback[key];
    try {
      return await _storage.read(key: key);
    } catch (_) {
      return _memFallback[key];
    }
  }

  Future<void> _write(String key, String value) async {
    _memFallback[key] = value;
    if (_storage == null) return;
    try {
      await _storage.write(key: key, value: value);
    } catch (_) {
      // Fallback en memoria si el entorno no soporta keychain nativo.
    }
  }

  Future<void> _delete(String key) async {
    _memFallback.remove(key);
    if (_storage == null) return;
    try {
      await _storage.delete(key: key);
    } catch (_) {
      // Ignorado en entornos sin keychain nativo.
    }
  }

  Future<TelegramSettings> loadSettings() async {
    final enabled = (await _read(_kEnabled)) == '1';
    final token = (await _read(_kBotToken)) ?? '';
    final adminChat = (await _read(_kAdminChatId)) ?? '';
    final catalogChat = (await _read(_kCatalogChatId)) ?? '';
    final notifySalesRaw = await _read(_kNotifySales);
    final autoBackup = (await _read(_kAutoBackup)) == '1';

    return TelegramSettings(
      enabled: enabled,
      botToken: token,
      adminChatId: adminChat,
      catalogChatId: catalogChat,
      notifySales: notifySalesRaw == null ? true : notifySalesRaw == '1',
      autoSendBackup: autoBackup,
    );
  }

  Future<void> saveSettings(TelegramSettings settings) async {
    await _write(_kEnabled, settings.enabled ? '1' : '0');
    await _write(_kBotToken, settings.botToken.trim());
    await _write(_kAdminChatId, settings.adminChatId.trim());
    await _write(_kCatalogChatId, settings.catalogChatId.trim());
    await _write(_kNotifySales, settings.notifySales ? '1' : '0');
    await _write(_kAutoBackup, settings.autoSendBackup ? '1' : '0');
  }

  Future<void> clearCredentials() async {
    for (final k in [
      _kEnabled,
      _kBotToken,
      _kAdminChatId,
      _kCatalogChatId,
      _kNotifySales,
      _kAutoBackup,
    ]) {
      await _delete(k);
    }
  }

  Uri _apiUri(String token, String method) =>
      Uri.parse('https://api.telegram.org/bot${token.trim()}/$method');

  static String escapeHtml(String text) => text
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');

  /// Valida el token con `getMe` y envía un mensaje de prueba al `chatId`.
  Future<TelegramResult> testConnection({
    required String botToken,
    required String chatId,
    String? companyName,
  }) async {
    final cleanToken = botToken.trim();
    final cleanChat = chatId.trim();
    if (cleanToken.isEmpty || cleanChat.isEmpty) {
      return const TelegramResult(
        ok: false,
        message: 'Ingresa el Bot Token y el Chat ID para probar la conexión.',
      );
    }

    try {
      final meResp = await _http
          .get(_apiUri(cleanToken, 'getMe'))
          .timeout(const Duration(seconds: 15));
      final meJson = jsonDecode(meResp.body) as Map<String, dynamic>;
      if (meResp.statusCode != 200 || meJson['ok'] != true) {
        return TelegramResult(
          ok: false,
          message:
              'Token inválido: ${meJson['description'] ?? 'revisa el token de @BotFather'}',
        );
      }
      final botUser =
          (meJson['result'] as Map<String, dynamic>)['username'] as String? ??
              'tu_bot';

      final brand = (companyName != null && companyName.trim().isNotEmpty)
          ? companyName.trim()
          : AppConstants.appName;
      final testMsg =
          '✅ <b>Conexión exitosa con ${escapeHtml(brand)}</b>\n'
          'Bot: @$botUser\n'
          'Desde ahora podrás recibir respaldos .zip, alertas de ventas y publicar catálogos desde ${AppConstants.appName}.';

      final sendRes = await sendMessageWithCredentials(
        botToken: cleanToken,
        chatId: cleanChat,
        htmlMessage: testMsg,
      );
      if (!sendRes.ok) {
        return TelegramResult(
          ok: false,
          botUsername: botUser,
          message: 'Bot @$botUser válido, pero falló el envío al Chat ID: ${sendRes.message}',
        );
      }

      return TelegramResult(
        ok: true,
        botUsername: botUser,
        message: 'Conectado correctamente con @$botUser. Revisa tu Telegram.',
      );
    } catch (e) {
      return TelegramResult(
        ok: false,
        message: 'Sin conexión o error al contactar Telegram: $e',
      );
    }
  }

  /// Consulta `getUpdates` del bot para detectar automáticamente los Chat IDs
  /// recientes que le escribieron `/start` o lo añadieron a un grupo/canal.
  Future<List<TelegramDetectedChat>> detectRecentChats(String botToken) async {
    final cleanToken = botToken.trim();
    if (cleanToken.isEmpty) return const [];
    final resp = await _http
        .get(_apiUri(cleanToken, 'getUpdates'))
        .timeout(const Duration(seconds: 15));
    final body = jsonDecode(resp.body) as Map<String, dynamic>;
    if (resp.statusCode != 200 || body['ok'] != true) {
      throw StateError(
        body['description']?.toString() ?? 'No se pudieron consultar chats.',
      );
    }
    final updates = (body['result'] as List<dynamic>? ?? const []);
    final seen = <String, TelegramDetectedChat>{};

    void extractChat(dynamic chatObj) {
      if (chatObj is! Map<String, dynamic>) return;
      final id = chatObj['id']?.toString();
      if (id == null || id.isEmpty) return;
      final type = chatObj['type']?.toString() ?? 'private';
      final title = (chatObj['title'] as String?) ??
          [
            chatObj['first_name'] as String?,
            chatObj['last_name'] as String?,
          ].where((s) => s != null && s.trim().isNotEmpty).join(' ');
      final username = chatObj['username'] as String?;
      final label = title.isNotEmpty
          ? (username != null ? '$title (@$username)' : title)
          : (username != null ? '@$username' : 'Chat $id');
      seen[id] = TelegramDetectedChat(chatId: id, title: label, type: type);
    }

    for (final raw in updates) {
      if (raw is! Map<String, dynamic>) continue;
      extractChat((raw['message'] as Map<String, dynamic>?)?['chat']);
      extractChat((raw['channel_post'] as Map<String, dynamic>?)?['chat']);
      extractChat((raw['my_chat_member'] as Map<String, dynamic>?)?['chat']);
    }
    return seen.values.toList();
  }

  Future<TelegramResult> sendMessageWithCredentials({
    required String botToken,
    required String chatId,
    required String htmlMessage,
  }) async {
    try {
      final resp = await _http
          .post(
            _apiUri(botToken, 'sendMessage'),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'chat_id': chatId.trim(),
              'text': htmlMessage,
              'parse_mode': 'HTML',
              'disable_web_page_preview': true,
            }),
          )
          .timeout(const Duration(seconds: 15));
      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      if (resp.statusCode == 200 && body['ok'] == true) {
        return const TelegramResult(ok: true, message: 'Mensaje enviado a Telegram.');
      }
      return TelegramResult(
        ok: false,
        message: body['description']?.toString() ?? 'Error HTTP ${resp.statusCode}',
      );
    } catch (e) {
      return TelegramResult(
        ok: false,
        message: 'No se pudo conectar con Telegram: $e',
      );
    }
  }

  /// Envía un mensaje al chat admin (o al `chatIdOverride` indicado).
  Future<TelegramResult> sendMessage(
    String htmlMessage, {
    String? chatIdOverride,
  }) async {
    final settings = await loadSettings();
    if (!settings.isBotReady) {
      return const TelegramResult(
        ok: false,
        message: 'Configura y activa Telegram primero en Admin > Telegram.',
      );
    }
    return sendMessageWithCredentials(
      botToken: settings.botToken,
      chatId: chatIdOverride ?? settings.adminChatId,
      htmlMessage: htmlMessage,
    );
  }

  /// Envía un archivo (`.zip` de backup o `.pdf` de catálogo) vía `/sendDocument`.
  Future<TelegramResult> sendDocument({
    required Uint8List bytes,
    required String fileName,
    required String caption,
    bool toCatalogChannel = false,
  }) async {
    final settings = await loadSettings();
    if (!settings.isBotReady) {
      return const TelegramResult(
        ok: false,
        message: 'Configura y activa Telegram primero en Admin > Telegram.',
      );
    }
    if (bytes.length > _maxTelegramFileBytes) {
      return const TelegramResult(
        ok: false,
        message: 'El archivo supera el límite de 50 MB de Telegram Bot API.',
      );
    }

    final targetChat = toCatalogChannel
        ? settings.effectiveCatalogChatId
        : settings.adminChatId;

    try {
      final req = http.MultipartRequest(
        'POST',
        _apiUri(settings.botToken, 'sendDocument'),
      )
        ..fields['chat_id'] = targetChat
        ..fields['caption'] = caption
        ..fields['parse_mode'] = 'HTML'
        ..files.add(
          http.MultipartFile.fromBytes(
            'document',
            bytes,
            filename: fileName,
          ),
        );

      final streamed = await _http.send(req).timeout(const Duration(seconds: 60));
      final resp = await http.Response.fromStream(streamed);
      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      if (resp.statusCode == 200 && body['ok'] == true) {
        return TelegramResult(
          ok: true,
          message: 'Archivo "$fileName" enviado correctamente a Telegram.',
        );
      }
      return TelegramResult(
        ok: false,
        message: body['description']?.toString() ?? 'Error HTTP ${resp.statusCode}',
      );
    } catch (e) {
      return TelegramResult(
        ok: false,
        message: 'Error al subir archivo a Telegram: $e',
      );
    }
  }

  /// Publica un producto individual (sin exponer jamás el costo) en el canal/chat
  /// de Telegram: 1 foto con `/sendPhoto`, varias fotos como álbum `/sendMediaGroup`
  /// o solo texto si no tiene fotos.
  Future<TelegramResult> publishProductToChannel({
    required ProductWithStock item,
    required BusinessConfigRow? config,
    required MediaStorageService media,
  }) async {
    final settings = await loadSettings();
    if (!settings.isBotReady) {
      return const TelegramResult(
        ok: false,
        message: 'Configura y activa Telegram primero en Admin > Telegram.',
      );
    }

    final company = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final price = CurrencyFormatter.formatCents(item.product.salePriceCents);
    final caption = <String>[
      '✨ <b>${escapeHtml(item.product.name)}</b>',
      '💵 Precio: <b>$price</b>',
      if (item.product.size?.isNotEmpty ?? false)
        '📏 Talla: ${escapeHtml(item.product.size!)}',
      if (item.product.color?.isNotEmpty ?? false)
        '🎨 Color: ${escapeHtml(item.product.color!)}',
      if (item.product.brand?.isNotEmpty ?? false)
        '🏷️ Marca: ${escapeHtml(item.product.brand!)}',
      '📦 Disponible: ${item.availableQty} unidad(es)',
      '— ${escapeHtml(company)}',
    ].join('\n');

    final paths = ProductImagesCodec.parse(item.product.imagePath);
    final photos = <Uint8List>[];
    for (final p in paths.take(10)) {
      final b = await media.readBytes(p);
      if (b != null && b.isNotEmpty) photos.add(b);
    }

    final targetChat = settings.effectiveCatalogChatId;
    if (photos.isEmpty) {
      return sendMessageWithCredentials(
        botToken: settings.botToken,
        chatId: targetChat,
        htmlMessage: caption,
      );
    }

    try {
      if (photos.length == 1) {
        final req = http.MultipartRequest(
          'POST',
          _apiUri(settings.botToken, 'sendPhoto'),
        )
          ..fields['chat_id'] = targetChat
          ..fields['caption'] = caption
          ..fields['parse_mode'] = 'HTML'
          ..files.add(
            http.MultipartFile.fromBytes(
              'photo',
              photos.first,
              filename: 'producto.jpg',
            ),
          );
        final streamed =
            await _http.send(req).timeout(const Duration(seconds: 45));
        final resp = await http.Response.fromStream(streamed);
        final body = jsonDecode(resp.body) as Map<String, dynamic>;
        if (resp.statusCode == 200 && body['ok'] == true) {
          return const TelegramResult(
            ok: true,
            message: 'Producto publicado en Telegram.',
          );
        }
        return TelegramResult(
          ok: false,
          message: body['description']?.toString() ?? 'Error HTTP ${resp.statusCode}',
        );
      }

      // Múltiples fotos -> álbum con /sendMediaGroup
      final mediaEntries = <Map<String, dynamic>>[];
      final req = http.MultipartRequest(
        'POST',
        _apiUri(settings.botToken, 'sendMediaGroup'),
      )..fields['chat_id'] = targetChat;

      for (var i = 0; i < photos.length; i++) {
        final attachName = 'photo_$i';
        mediaEntries.add({
          'type': 'photo',
          'media': 'attach://$attachName',
          if (i == 0) 'caption': caption,
          if (i == 0) 'parse_mode': 'HTML',
        });
        req.files.add(
          http.MultipartFile.fromBytes(
            attachName,
            photos[i],
            filename: 'producto_${i + 1}.jpg',
          ),
        );
      }
      req.fields['media'] = jsonEncode(mediaEntries);

      final streamed =
          await _http.send(req).timeout(const Duration(seconds: 60));
      final resp = await http.Response.fromStream(streamed);
      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      if (resp.statusCode == 200 && body['ok'] == true) {
        return TelegramResult(
          ok: true,
          message:
              'Álbum (${photos.length} fotos) publicado en Telegram.',
        );
      }
      return TelegramResult(
        ok: false,
        message: body['description']?.toString() ?? 'Error HTTP ${resp.statusCode}',
      );
    } catch (e) {
      return TelegramResult(
        ok: false,
        message: 'Error al publicar en Telegram: $e',
      );
    }
  }

  /// Alerta silenciosa automática al dueño al registrar una venta o un pago/abono.
  /// Jamás lanza excepción ni bloquea el flujo offline si no hay internet.
  Future<void> notifySaleEventSilently({
    required String eventTitle,
    required SaleWithDetails detail,
    String? extraLine,
  }) async {
    try {
      final settings = await loadSettings();
      if (!settings.isBotReady || !settings.notifySales) return;
      final s = detail.sale;
      final lines = <String>[
        '🔔 <b>${escapeHtml(eventTitle)}</b>',
        '🧾 Venta: <b>${escapeHtml(s.saleCode)}</b> · ${escapeHtml(SaleStatus.label(s.status))}',
        '👤 Cliente: ${escapeHtml(detail.customer.name)}',
        '💵 Total: <b>${CurrencyFormatter.formatCents(s.grandTotalCents)}</b>',
        '✅ Cobrado: ${CurrencyFormatter.formatCents(s.paidAmountCents)} · Pendiente: ${CurrencyFormatter.formatCents(s.balanceDueCents)}',
        if (s.nextPaymentDate != null && s.balanceDueCents > 0)
          '📅 Próximo cobro: ${DateFormatter.formatIsoDate(s.nextPaymentDate)}',
        if (extraLine != null && extraLine.trim().isNotEmpty)
          escapeHtml(extraLine.trim()),
      ];
      await sendMessageWithCredentials(
        botToken: settings.botToken,
        chatId: settings.adminChatId,
        htmlMessage: lines.join('\n'),
      );
    } catch (_) {
      // Silencioso para respetar el diseño 100% offline-first.
    }
  }

  /// Envía resumen diario rápido al dueño desde la pantalla de Inicio.
  Future<TelegramResult> sendDailySummary({
    required String businessName,
    required int todayRevenueCents,
    required int todayCollectedCents,
    required int totalReceivableCents,
    required int dueTodayCount,
    required int pendingDeliveriesCount,
  }) async {
    final todayStr = DateFormatter.formatDate(DateTime.now());
    final msg = [
      '📊 <b>Resumen diario · ${escapeHtml(businessName)}</b>',
      '📅 Fecha: $todayStr',
      '',
      '💰 Ventas efectivas hoy: <b>${CurrencyFormatter.formatCents(todayRevenueCents)}</b>',
      '🏦 Cobros recibidos hoy: <b>${CurrencyFormatter.formatCents(todayCollectedCents)}</b>',
      '⏳ Total por cobrar: <b>${CurrencyFormatter.formatCents(totalReceivableCents)}</b>',
      '🔔 Cobros hoy / vencidos: <b>$dueTodayCount</b>',
      '📦 Pedidos por entregar: <b>$pendingDeliveriesCount</b>',
    ].join('\n');
    return sendMessage(msg);
  }

  /// Construye la URL de **Telegram Asistido** (`t.me`) para un cliente individual:
  /// - Si se detecta un `@usuario` en `usernameOrNotes`, abre `https://t.me/<usuario>?text=...`
  /// - Si tiene teléfono, abre `https://t.me/+<codigo><numero>?text=...`
  static Uri? buildAssistedChatUri({
    required String phoneCountryCode,
    required String phoneNumber,
    String? usernameOrNotes,
    required String message,
  }) {
    final encoded = Uri.encodeComponent(message);
    if (usernameOrNotes != null && usernameOrNotes.isNotEmpty) {
      final match = RegExp(r'@([A-Za-z0-9_]{4,32})').firstMatch(usernameOrNotes);
      if (match != null) {
        return Uri.parse('https://t.me/${match.group(1)}?text=$encoded');
      }
    }
    final normalized = AssistedWhatsAppService.normalizePhoneForWaMe(
      phoneCountryCode,
      phoneNumber,
    );
    if (normalized.isEmpty) return null;
    return Uri.parse('https://t.me/+$normalized?text=$encoded');
  }

  /// Abre el chat de Telegram con el cliente (envío asistido en 1 toque),
  /// con fallback automático al menú compartir del sistema.
  Future<bool> openAssistedChat({
    required String phoneCountryCode,
    required String phoneNumber,
    String? usernameOrNotes,
    required String message,
  }) async {
    final uri = buildAssistedChatUri(
      phoneCountryCode: phoneCountryCode,
      phoneNumber: phoneNumber,
      usernameOrNotes: usernameOrNotes,
      message: message,
    );
    if (uri != null) {
      try {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        if (launched) return true;
      } catch (_) {
        // Fallback al menú compartir del sistema.
      }
    }
    await SharePlus.instance.share(ShareParams(text: message));
    return false;
  }
}
