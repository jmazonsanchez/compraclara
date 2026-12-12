import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/date_formatter.dart';
import '../app_database.dart';

/// Datos semilla mínimos que SÍ deben existir en producción al instalar la app:
/// - Fila única `business_config` vacía (con `onboardingCompleted = false`).
/// - 6 categorías iniciales editables (Blusas, Faldas, Ropa, Lencería, Accesorios, Belleza).
/// - 4 plantillas base de WhatsApp.
///
/// NUNCA inserta compras, productos, clientes ni ventas de prueba.
abstract final class ProductionSeed {
  static const _uuid = Uuid();

  static Future<void> seedIfNeeded(AppDatabase db) async {
    final now = DateFormatter.nowIsoUtc();

    await db.transaction(() async {
      // 1. Configuración singleton del negocio (id = 1)
      final existingConfig = await (db.select(
        db.businessConfigs,
      )..where((t) => t.id.equals(1))).getSingleOrNull();

      if (existingConfig == null) {
        await db.into(db.businessConfigs).insert(
              BusinessConfigsCompanion.insert(
                id: const Value(1),
                onboardingCompleted: const Value(false),
                companyName: const Value(''),
                countryName: const Value(AppConstants.defaultCountryName),
                phoneCountryCode:
                    const Value(AppConstants.defaultPhoneCountryCode),
                currencyCode: const Value(AppConstants.defaultCurrencyCode),
                updatedAt: now,
              ),
            );
      }

      // 2. Categorías iniciales editables (solo si la tabla está totalmente vacía)
      final existingCategories = await db.select(db.categories).get();
      if (existingCategories.isEmpty) {
        const defaultCategories = [
          'Blusas',
          'Faldas',
          'Ropa',
          'Lencería',
          'Accesorios',
          'Belleza',
        ];
        for (final name in defaultCategories) {
          await db.into(db.categories).insert(
                CategoriesCompanion.insert(
                  uuid: _uuid.v4(),
                  name: name,
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      // 3. Plantillas base de WhatsApp
      final existingTemplates = await db.select(db.messageTemplates).get();
      if (existingTemplates.isEmpty) {
        final templates = [
          MessageTemplatesCompanion.insert(
            templateKey: MessageTemplateKey.salePending,
            title: 'Venta de Producto (Resumen y Pago)',
            body: 'Hola {cliente} 👋, ¡acabas de realizar tu compra en *{negocio}*!\n\n'
                '*Detalle de tu compra:*\n'
                '{detalle}\n'
                'Subtotal productos: {subtotal}\n'
                'Descuento: {descuento}\n'
                'Envío a domicilio: {envio}\n'
                '*Total a cancelar: {total}*\n\n'
                'Puedes realizar tu pago en *Efectivo* o mediante *Transferencia bancaria*:\n'
                '{datos_bancarios}\n\n'
                'Si pagas por transferencia, envíanos tu comprobante por este medio para confirmar tu pedido ✨',
            updatedAt: now,
          ),
          MessageTemplatesCompanion.insert(
            templateKey: MessageTemplateKey.salePartialConfirm,
            title: 'Confirmación de Abono',
            body: 'Hola {cliente} 👋, confirmamos tu abono en *{negocio}*.\n\n'
                'Total pedido: {total}\n'
                'Abonado hasta hoy: {abonado}\n'
                '*Saldo pendiente: {saldo}*\n'
                'Próxima fecha de cobro: {fecha_cobro}\n\n'
                '¡Gracias por tu confianza! 🌷',
            updatedAt: now,
          ),
          MessageTemplatesCompanion.insert(
            templateKey: MessageTemplateKey.saleEffective,
            title: 'Pago Confirmado (Venta Efectiva)',
            body: 'Hola {cliente} ✅, tu pago en *{negocio}* ha sido confirmado.\n\n'
                '{detalle}\n'
                'Envío: {envio}\n'
                '*Total pagado: {total}*\n\n'
                '¡Muchas gracias por tu compra! ✨',
            updatedAt: now,
          ),
          MessageTemplatesCompanion.insert(
            templateKey: MessageTemplateKey.paymentReminder,
            title: 'Recordatorio de Cobro de Abono',
            body: 'Hola {cliente} 👋, te saludamos de *{negocio}*.\n'
                'Te recordamos amablemente que hoy ({fecha_cobro}) corresponde tu abono pendiente.\n\n'
                'Total pedido: {total}\n'
                'Abonado: {abonado}\n'
                '*Saldo pendiente: {saldo}*\n\n'
                '{datos_bancarios}\n'
                'Quedamos atentos, ¡muchas gracias! 🌷',
            updatedAt: now,
          ),
        ];

        for (final tpl in templates) {
          await db.into(db.messageTemplates).insert(tpl);
        }
      } else {
        // Actualiza la plantilla base SALE_PENDING si aún conserva el texto antiguo sin personalizar.
        final oldPending = existingTemplates
            .where(
              (t) =>
                  t.templateKey == MessageTemplateKey.salePending &&
                  t.title == 'Pedido Pendiente de Pago',
            )
            .firstOrNull;
        if (oldPending != null) {
          await (db.update(db.messageTemplates)
                ..where((t) => t.id.equals(oldPending.id)))
              .write(
            MessageTemplatesCompanion(
              title: const Value('Venta de Producto (Resumen y Pago)'),
              body: const Value(
                'Hola {cliente} 👋, ¡acabas de realizar tu compra en *{negocio}*!\n\n'
                '*Detalle de tu compra:*\n'
                '{detalle}\n'
                'Subtotal productos: {subtotal}\n'
                'Descuento: {descuento}\n'
                'Envío a domicilio: {envio}\n'
                '*Total a cancelar: {total}*\n\n'
                'Puedes realizar tu pago en *Efectivo* o mediante *Transferencia bancaria*:\n'
                '{datos_bancarios}\n\n'
                'Si pagas por transferencia, envíanos tu comprobante por este medio para confirmar tu pedido ✨',
              ),
              updatedAt: Value(now),
            ),
          );
        }
      }
    });
  }
}
