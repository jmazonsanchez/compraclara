import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../utils/currency_formatter.dart';

/// Servicio local de notificaciones programadas para:
/// - Recordatorios en la fecha de cobro de abonos parciales (`next_payment_date`).
/// - Recordatorio de respaldo automático/externo vencido.
class LocalNotificationService {
  LocalNotificationService();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS &&
        defaultTargetPlatform != TargetPlatform.macOS) {
      return;
    }
    try {
      tzdata.initializeTimeZones();
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwin = DarwinInitializationSettings();
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: android,
          iOS: darwin,
          macOS: darwin,
        ),
      );
      _initialized = true;
    } catch (_) {
      // Ignora de forma segura en entornos de prueba/headless sin canal nativo.
    }
  }

  Future<void> schedulePaymentReminder({
    required int saleId,
    required String customerName,
    required int balanceDueCents,
    required DateTime dueDate,
    int reminderHour = 9,
  }) async {
    if (kIsWeb) return;
    await initialize();
    if (!_initialized) return;

    try {
      final localDate = dueDate.toLocal();
      var scheduled = tz.TZDateTime(
        tz.local,
        localDate.year,
        localDate.month,
        localDate.day,
        reminderHour.clamp(0, 23),
        0,
      );
      final now = tz.TZDateTime.now(tz.local);
      if (scheduled.isBefore(now)) {
        scheduled = now.add(const Duration(minutes: 1));
      }

      await _plugin.zonedSchedule(
        id: 10000 + saleId,
        title: 'Cobro programado · $customerName',
        body:
            'Hoy corresponde cobrar saldo pendiente de ${CurrencyFormatter.formatCents(balanceDueCents)}. Toca para enviar recordatorio por WhatsApp.',
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'compraclara_payments',
            'Recordatorios de Cobros',
            channelDescription:
                'Alertas locales para cobrar abonos parciales programados',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: 'sale:$saleId',
      );
    } catch (_) {
      // Fallback silencioso si el dispositivo restringe alarmas exactas.
    }
  }

  Future<void> cancelPaymentReminder(int saleId) async {
    if (kIsWeb || !_initialized) return;
    try {
      await _plugin.cancel(id: 10000 + saleId);
    } catch (_) {}
  }

  Future<void> showBackupReminder(int daysElapsed) async {
    if (kIsWeb) return;
    await initialize();
    if (!_initialized) return;
    try {
      await _plugin.show(
        id: 99001,
        title: 'Respaldo de Compra Clara recomendado',
        body:
            'Han pasado $daysElapsed días desde tu último backup. Exporta una copia .zip fuera del celular para proteger tus datos.',
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'compraclara_backups',
            'Recordatorios de Respaldo',
            channelDescription: 'Avisos periódicos para exportar backups .zip',
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    } catch (_) {}
  }
}
