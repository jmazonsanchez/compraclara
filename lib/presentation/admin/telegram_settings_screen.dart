import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/services/telegram_service.dart';
import '../../data/providers/app_providers.dart';

/// Configuración de Telegram (Bot API para backups .zip, publicación de catálogo
/// en canal y alertas automáticas + información de chat asistido t.me).
class TelegramSettingsView extends ConsumerStatefulWidget {
  const TelegramSettingsView({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<TelegramSettingsView> createState() =>
      _TelegramSettingsViewState();
}

class _TelegramSettingsViewState extends ConsumerState<TelegramSettingsView> {
  final _tokenCtrl = TextEditingController();
  final _adminChatCtrl = TextEditingController();
  final _catalogChatCtrl = TextEditingController();

  bool _loading = true;
  bool _busy = false;
  bool _obscureToken = true;
  bool _enabled = false;
  bool _notifySales = true;
  bool _autoSendBackup = false;
  List<TelegramDetectedChat> _detectedChats = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ref.read(telegramServiceProvider).loadSettings();
    if (!mounted) return;
    setState(() {
      _enabled = s.enabled;
      _tokenCtrl.text = s.botToken;
      _adminChatCtrl.text = s.adminChatId;
      _catalogChatCtrl.text = s.catalogChatId;
      _notifySales = s.notifySales;
      _autoSendBackup = s.autoSendBackup;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _tokenCtrl.dispose();
    _adminChatCtrl.dispose();
    _catalogChatCtrl.dispose();
    super.dispose();
  }

  TelegramSettings _currentDraft() => TelegramSettings(
        enabled: _enabled,
        botToken: _tokenCtrl.text.trim(),
        adminChatId: _adminChatCtrl.text.trim(),
        catalogChatId: _catalogChatCtrl.text.trim(),
        notifySales: _notifySales,
        autoSendBackup: _autoSendBackup,
      );

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await ref.read(telegramServiceProvider).saveSettings(_currentDraft());
      ref.read(dataRevisionProvider.notifier).bump();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Configuración de Telegram guardada de forma segura.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _detectChats() async {
    final token = _tokenCtrl.text.trim();
    if (token.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero pega el Bot Token obtenido en @BotFather.'),
        ),
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final chats =
          await ref.read(telegramServiceProvider).detectRecentChats(token);
      if (!mounted) return;
      setState(() => _detectedChats = chats);
      if (chats.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se detectaron chats recientes. Abre tu bot en Telegram, toca /start y vuelve a intentar.',
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Se detectaron ${chats.length} chat(s). Toca uno para seleccionarlo.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Bad state: ', '')),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _testConnection() async {
    setState(() => _busy = true);
    try {
      final config = await ref.read(adminRepositoryProvider).getConfig();
      final res = await ref.read(telegramServiceProvider).testConnection(
            botToken: _tokenCtrl.text.trim(),
            chatId: _adminChatCtrl.text.trim(),
            companyName: config?.companyName,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.message)),
      );
      if (res.ok && !_enabled) {
        setState(() => _enabled = true);
        await ref.read(telegramServiceProvider).saveSettings(_currentDraft());
        ref.read(dataRevisionProvider.notifier).bump();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final body = _loading
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: scheme.primaryContainer.withValues(alpha: 0.35),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.send_rounded, color: scheme.primary),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Integración Telegram (Bot + Canal + Asistido)',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Tu Bot Token se guarda cifrado únicamente en tu dispositivo. '
                        'Envía backups .zip a tu nube privada, publica tu Catálogo PDF 9:16 '
                        'o productos en tu canal y recibe alertas de ventas.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: ExpansionTile(
                  leading: Icon(
                    Icons.help_outline_rounded,
                    color: scheme.primary,
                  ),
                  title: const Text(
                    'Guía rápida: cómo crear tu Bot en 1 minuto',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  children: const [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '1. Abre Telegram y busca @BotFather.\n'
                        '2. Escribe /newbot, dale un nombre (ej. Mi Tienda Bot) y copia el Token.\n'
                        '3. Abre el chat de tu nuevo bot y presiona Iniciar (/start).\n'
                        '4. Pega el Token aquí abajo y toca "Detectar Chat ID" para llenar tu ID automáticamente.\n'
                        '5. (Opcional) Para publicar catálogos en un Canal, añade tu bot como administrador del canal y coloca @tu_canal.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Habilitar Bot de Telegram',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text(
                          'Activa envíos directos desde Backup, Catálogo, Inicio y Ventas',
                        ),
                        value: _enabled,
                        onChanged: (v) => setState(() => _enabled = v),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _tokenCtrl,
                        obscureText: _obscureToken,
                        decoration: InputDecoration(
                          labelText: 'Bot Token (@BotFather) *',
                          hintText: '123456789:AAH...',
                          prefixIcon: const Icon(Icons.key_outlined),
                          suffixIcon: IconButton(
                            onPressed: () =>
                                setState(() => _obscureToken = !_obscureToken),
                            icon: Icon(
                              _obscureToken
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _adminChatCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Chat ID personal / admin *',
                          hintText: 'Ej. 987654321 (para backups y alertas)',
                          prefixIcon: Icon(Icons.person_pin_outlined),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _detectChats,
                          icon: const Icon(Icons.radar_rounded, size: 18),
                          label: const Text('Detectar mi Chat ID automáticamente'),
                        ),
                      ),
                      if (_detectedChats.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final chat in _detectedChats)
                              ActionChip(
                                avatar: Icon(
                                  chat.type == 'channel'
                                      ? Icons.campaign_outlined
                                      : Icons.chat_bubble_outline_rounded,
                                  size: 16,
                                ),
                                label: Text('${chat.title} · ${chat.chatId}'),
                                onPressed: () {
                                  setState(() {
                                    if (chat.type == 'channel') {
                                      _catalogChatCtrl.text = chat.chatId;
                                    } else {
                                      _adminChatCtrl.text = chat.chatId;
                                    }
                                  });
                                },
                              ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextField(
                        controller: _catalogChatCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Canal o Grupo de Catálogo (opcional)',
                          hintText: 'Ej. @mitienda_catalogo o -1001234567890',
                          helperText:
                              'Si queda vacío, el catálogo se envía a tu Chat ID personal',
                          prefixIcon: Icon(Icons.campaign_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Alertas automáticas de ventas y cobros'),
                        subtitle: const Text(
                          'Recibe un aviso en tu Telegram al registrar ventas o abonos',
                        ),
                        value: _notifySales,
                        onChanged: (v) => setState(() => _notifySales = v),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Enviar backup automático a Telegram'),
                        subtitle: const Text(
                          'Sube una copia del .zip a tu chat privado al generar backups automáticos',
                        ),
                        value: _autoSendBackup,
                        onChanged: (v) => setState(() => _autoSendBackup = v),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          FilledButton.icon(
                            onPressed: _busy ? null : _save,
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('Guardar configuración'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: _busy ? null : _testConnection,
                            icon: const Icon(Icons.check_circle_outline_rounded),
                            label: Text(
                              _busy ? 'Probando...' : 'Probar conexión',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: Icon(Icons.forum_outlined, color: scheme.secondary),
                  title: const Text(
                    'Telegram Asistido para clientes (Activo)',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Desde cualquier Venta puedes enviar el mensaje de compra o recordatorio '
                    'de diferido directo al Telegram del cliente (por su teléfono o @usuario en notas).',
                  ),
                ),
              ),
            ],
          );

    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: const Text('Telegram (Bot y Canal)')),
      body: SafeArea(child: body),
    );
  }
}
