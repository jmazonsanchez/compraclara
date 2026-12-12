import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/config/app_env.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/date_formatter.dart';
import '../app_database.dart';

/// Seeder de data de prueba EXCLUSIVO para desarrollo y QA visual con Playwright.
///
/// REGLA ESTRICTA:
/// - Solo se ejecuta si `AppEnv.seedDemoData == true` (`--dart-define=SEED_DEMO_DATA=true`)
///   y jamás en builds release (`!kReleaseMode`).
/// - En cualquier APK/AAB de instalación móvil (`flutter build apk --release`),
///   este código es inactivo y eliminado por tree-shaking.
abstract final class DevDemoSeeder {
  static const _uuid = Uuid();

  static Future<void> seedIfNeeded(AppDatabase db) async {
    if (!AppEnv.seedDemoData) return;

    // Si ya hay compras cargadas, no duplicar data demo.
    final existingPurchases = await db.select(db.purchases).get();
    if (existingPurchases.isNotEmpty) return;

    final now = DateTime.now();
    final nowIso = now.toUtc().toIso8601String();
    final categories = await db.select(db.categories).get();
    if (categories.isEmpty) return;

    int catIdByName(String name) {
      return categories
          .firstWhere(
            (c) => c.name.toLowerCase() == name.toLowerCase(),
            orElse: () => categories.first,
          )
          .id;
    }

    await db.transaction(() async {
      // Configurar empresa demo solo para QA visual
      await (db.update(db.businessConfigs)..where((t) => t.id.equals(1))).write(
        BusinessConfigsCompanion(
          onboardingCompleted: const Value(true),
          companyName: const Value('Boutique CompraClara QA'),
          phoneNumber: const Value('0991234567'),
          address: const Value('Quito, Ecuador'),
          socialLinks: const Value('@boutique.compraclara'),
          updatedAt: Value(nowIso),
        ),
      );

      // Cuenta bancaria demo
      final bankId = await db.into(db.bankAccounts).insert(
            BankAccountsCompanion.insert(
              uuid: _uuid.v4(),
              bankName: 'Banco Pichincha',
              accountType: const Value('Ahorros'),
              accountNumber: '2200123456',
              holderName: 'Boutique CompraClara',
              isPrimary: const Value(true),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Compras demo (2 habilitadas: una con abonos y otra pago completo)
      final blusasCatId = catIdByName('Blusas');
      final bellezaCatId = catIdByName('Belleza');

      final purchase1Id = await db.into(db.purchases).insert(
            PurchasesCompanion.insert(
              uuid: _uuid.v4(),
              sequenceNumber: 1,
              categoryId: blusasCatId,
              name: DateFormatter.buildPurchaseName(
                sequenceNumber: 1,
                categoryName: 'Blusas',
                date: now.subtract(const Duration(days: 5)),
              ),
              purchaseDate:
                  now.subtract(const Duration(days: 5)).toUtc().toIso8601String(),
              status: const Value(PurchaseStatus.habilitada),
              allowsPartialPayments: const Value(true),
              additionalExpensesCents: const Value(1500), // $15.00 flete
              additionalExpensesNote: const Value('Envío proveedor Quito'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      final purchase2Id = await db.into(db.purchases).insert(
            PurchasesCompanion.insert(
              uuid: _uuid.v4(),
              sequenceNumber: 2,
              categoryId: bellezaCatId,
              name: DateFormatter.buildPurchaseName(
                sequenceNumber: 2,
                categoryName: 'Belleza',
                date: now.subtract(const Duration(days: 2)),
              ),
              purchaseDate:
                  now.subtract(const Duration(days: 2)).toUtc().toIso8601String(),
              status: const Value(PurchaseStatus.habilitada),
              allowsPartialPayments: const Value(false),
              additionalExpensesCents: const Value(800), // $8.00 embalaje
              additionalExpensesNote: const Value('Cajas y bolsas de entrega'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Productos demo
      final prod1Id = await db.into(db.products).insert(
            ProductsCompanion.insert(
              uuid: _uuid.v4(),
              purchaseId: purchase1Id,
              categoryId: blusasCatId,
              sku: const Value('BLU-SAT-M'),
              name: 'Blusa Satinada Manga Corta',
              gender: const Value(ProductGender.mujer),
              size: const Value('M'),
              color: const Value('Rosa Pastel'),
              initialQty: const Value(10),
              costPriceCents: 950,
              salePriceCents: 1990,
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      final prod2Id = await db.into(db.products).insert(
            ProductsCompanion.insert(
              uuid: _uuid.v4(),
              purchaseId: purchase2Id,
              categoryId: bellezaCatId,
              sku: const Value('BEL-SER-VC'),
              name: 'Sérum Facial Vitamina C 30ml',
              gender: const Value(ProductGender.unisex),
              brand: const Value('GlowPure'),
              initialQty: const Value(12),
              costPriceCents: 600,
              salePriceCents: 1450,
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Cliente demo
      final customerId = await db.into(db.customers).insert(
            CustomersCompanion.insert(
              uuid: _uuid.v4(),
              name: 'María Fernanda López',
              phoneNumber: const Value('0987654321'),
              email: const Value('maria.demo@example.com'),
              address: const Value('Av. Amazonas y Naciones Unidas'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Venta efectiva multi-compra demo
      final saleId = await db.into(db.sales).insert(
            SalesCompanion.insert(
              uuid: _uuid.v4(),
              saleCode: 'V-2026-0001',
              customerId: customerId,
              saleDate: nowIso,
              status: const Value(SaleStatus.efectiva),
              deliveryStatus: const Value(DeliveryStatus.porEntregar),
              paymentMethodSummary: const Value(PaymentMethod.transferencia),
              productsSubtotalCents: const Value(3440),
              discountTotalCents: const Value(0),
              productsNetTotalCents: const Value(3440),
              shippingFeeCents: const Value(350),
              grandTotalCents: const Value(3790),
              paidAmountCents: const Value(3790),
              balanceDueCents: const Value(0),
              confirmedAt: Value(nowIso),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      await db.into(db.saleItems).insert(
            SaleItemsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: saleId,
              purchaseId: purchase1Id,
              productId: prod1Id,
              quantity: 1,
              unitCostSnapshotCents: 950,
              originalUnitPriceCents: 1990,
              finalUnitPriceCents: 1990,
              netLineTotalCents: 1990,
              lineProfitCents: 1040,
            ),
          );

      await db.into(db.saleItems).insert(
            SaleItemsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: saleId,
              purchaseId: purchase2Id,
              productId: prod2Id,
              quantity: 1,
              unitCostSnapshotCents: 600,
              originalUnitPriceCents: 1450,
              finalUnitPriceCents: 1450,
              netLineTotalCents: 1450,
              lineProfitCents: 850,
            ),
          );

      await db.into(db.salePayments).insert(
            SalePaymentsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: saleId,
              bankAccountId: Value(bankId),
              paymentDate: nowIso,
              amountCents: 3790,
              paymentMethod: PaymentMethod.transferencia,
              notes: const Value('Transferencia demo QA'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Salida sin venta demo (uso propio)
      await db.into(db.stockAdjustments).insert(
            StockAdjustmentsCompanion.insert(
              uuid: _uuid.v4(),
              purchaseId: purchase1Id,
              productId: prod1Id,
              adjustmentType: StockAdjustmentType.usoPropio,
              quantity: 1,
              unitCostSnapshotCents: 950,
              reason: const Value('Prenda muestra fotos'),
              adjustmentDate: nowIso,
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Venta EN_ABONOS con cobro programado HOY (para Agenda de Cobros en Inicio)
      final customer2Id = await db.into(db.customers).insert(
            CustomersCompanion.insert(
              uuid: _uuid.v4(),
              name: 'Valentina Herrera',
              phoneNumber: const Value('0994455667'),
              address: const Value('Cumbayá, Quito'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      final sale2Id = await db.into(db.sales).insert(
            SalesCompanion.insert(
              uuid: _uuid.v4(),
              saleCode: 'V-2026-0002',
              customerId: customer2Id,
              saleDate: nowIso,
              status: const Value(SaleStatus.enAbonos),
              deliveryStatus: const Value(DeliveryStatus.porEntregar),
              isInstallment: const Value(true),
              nextPaymentDate: Value(nowIso),
              paymentMethodSummary: const Value(PaymentMethod.efectivo),
              productsSubtotalCents: const Value(3980),
              discountTotalCents: const Value(0),
              productsNetTotalCents: const Value(3980),
              shippingFeeCents: const Value(200),
              grandTotalCents: const Value(4180),
              paidAmountCents: const Value(2000),
              balanceDueCents: const Value(2180),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      await db.into(db.saleItems).insert(
            SaleItemsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: sale2Id,
              purchaseId: purchase1Id,
              productId: prod1Id,
              quantity: 2,
              unitCostSnapshotCents: 950,
              originalUnitPriceCents: 1990,
              finalUnitPriceCents: 1990,
              netLineTotalCents: 3980,
              lineProfitCents: 2080,
            ),
          );

      await db.into(db.salePayments).insert(
            SalePaymentsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: sale2Id,
              paymentDate: nowIso,
              amountCents: 2000,
              paymentMethod: PaymentMethod.efectivo,
              notes: const Value('Abono inicial efectivo QA'),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );
    });
  }
}
