import 'dart:convert';
import 'dart:typed_data';

import 'package:compraclara/core/services/telegram_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('TelegramService: configuración, testConnection, detectRecentChats, sendDocument y t.me asistido', () async {
    final capturedPaths = <String>[];
    final mockClient = MockClient((request) async {
      capturedPaths.add(request.url.path);
      if (request.url.path.endsWith('/getMe')) {
        return http.Response(
          jsonEncode({
            'ok': true,
            'result': {'id': 1001, 'is_bot': true, 'username': 'brisavela_bot'},
          }),
          200,
        );
      }
      if (request.url.path.endsWith('/getUpdates')) {
        return http.Response(
          jsonEncode({
            'ok': true,
            'result': [
              {
                'update_id': 1,
                'message': {
                  'chat': {
                    'id': 987654321,
                    'type': 'private',
                    'first_name': 'Jorge',
                    'username': 'jmazon',
                  },
                },
              },
              {
                'update_id': 2,
                'channel_post': {
                  'chat': {
                    'id': -1001234567890,
                    'type': 'channel',
                    'title': 'Catálogo Brisa Vela',
                  },
                },
              },
            ],
          }),
          200,
        );
      }
      if (request.url.path.endsWith('/sendMessage') ||
          request.url.path.endsWith('/sendDocument')) {
        return http.Response(jsonEncode({'ok': true, 'result': {}}), 200);
      }
      return http.Response(jsonEncode({'ok': false}), 404);
    });

    final svc = TelegramService(httpClient: mockClient, inMemoryOnly: true);

    // 1. Persistencia de settings
    await svc.saveSettings(
      const TelegramSettings(
        enabled: true,
        botToken: '123456:TEST_TOKEN',
        adminChatId: '987654321',
        catalogChatId: '@brisavela_catalogo',
        notifySales: true,
        autoSendBackup: true,
      ),
    );
    final loaded = await svc.loadSettings();
    expect(loaded.isBotReady, isTrue);
    expect(loaded.effectiveCatalogChatId, '@brisavela_catalogo');

    // 2. Test de conexión (getMe + sendMessage)
    final conn = await svc.testConnection(
      botToken: '123456:TEST_TOKEN',
      chatId: '987654321',
      companyName: 'Brisa Vela',
    );
    expect(conn.ok, isTrue);
    expect(conn.botUsername, 'brisavela_bot');

    // 3. Autodetección de chats y canales
    final chats = await svc.detectRecentChats('123456:TEST_TOKEN');
    expect(chats.length, 2);
    expect(chats.any((c) => c.chatId == '987654321' && c.type == 'private'), isTrue);
    expect(chats.any((c) => c.chatId == '-1001234567890' && c.type == 'channel'), isTrue);

    // 4. Envío de documento (.zip / .pdf)
    final docRes = await svc.sendDocument(
      bytes: Uint8List.fromList([1, 2, 3, 4]),
      fileName: 'Coleccion_Diciembre.pdf',
      caption: 'Catálogo nuevo',
      toCatalogChannel: true,
    );
    expect(docRes.ok, isTrue);
    expect(capturedPaths.any((p) => p.endsWith('/sendDocument')), isTrue);

    // 5. Telegram Asistido (t.me por teléfono y por @usuario)
    final phoneUri = TelegramService.buildAssistedChatUri(
      phoneCountryCode: '+593',
      phoneNumber: '0991234567',
      message: 'Hola Ruth',
    );
    expect(phoneUri.toString(), startsWith('https://t.me/+593991234567?text='));

    final userUri = TelegramService.buildAssistedChatUri(
      phoneCountryCode: '+593',
      phoneNumber: '0991234567',
      usernameOrNotes: 'Cliente VIP @ruth_ec',
      message: 'Hola Ruth',
    );
    expect(userUri.toString(), startsWith('https://t.me/ruth_ec?text='));
  });
}
