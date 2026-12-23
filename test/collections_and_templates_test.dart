import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/backup_service.dart';
import 'package:compraclara/core/services/local_notification_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/providers/app_providers.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/data/repositories/inventory_repository.dart';
import 'package:compraclara/data/repositories/sales_repository.dart';
import 'package:compraclara/domain/models/sales_models.dart';
import 'package:compraclara/presentation/collections/collections_screen.dart';
import 'package:compraclara/presentation/sales/sale_detail_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MemMedia implements MediaStorageService {
  final Map<String, Uint8List> _files = {};

  @override
  Future<void> ensureDirectories() async {}

  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async {
    final k = '${folder.relativeDir}/${customFileName ?? _files.length}.jpg';
    _files[k] = rawBytes;
    return k;
  }

  @override
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  }) async {
    final k = '${folder.relativeDir}/$fileName';
    _files[k] = bytes;
    return k;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async =>
      _files[relativePath];

  @override
  Future<void> deleteFile(String relativePath) async =>
      _files.remove(relativePath);

  @override
  Future<List<String>> listFiles(MediaFolder folder) async => _files.keys
      .where((k) => k.startsWith('${folder.relativeDir}/'))
      .toList();
}

Future<({
  AppDatabase db,
  AdminRepository adminRepo,
  InventoryRepository invRepo,
  SalesRepository salesRepo,
  int productId,
  int purchaseId,
})> _setupEnv() async {
  final db = AppDatabase(NativeDatabase.memory());
  final adminRepo = AdminRepository(db);
  final invRepo = InventoryRepository(db);
  final salesRepo = SalesRepository(db, invRepo, LocalNotificationService());

  await adminRepo.completeOnboarding(
    companyName: 'Brisa Vela',
    countryName: 'Ecuador',
    phoneCountryCode: '+593',
    phoneNumber: '0991112222',
    themeMode: 'light',
    themePaletteId: 'pastel_rose',
  );

  final categories = await adminRepo.watchActiveCategories().first;
  final purchaseId = await invRepo.savePurchase(
    categoryId: categories.first.id,
    name: 'STOCK 1 - BLUSAS [22-12-2026]',
    purchaseDate: DateTime(2026, 12, 22),
    allowsPartialPayments: true,
    additionalExpensesCents: 0,
  );
  final productId = await invRepo.saveProduct(
    purchaseId: purchaseId,
    categoryId: categories.first.id,
    name: 'Blusa Satinada',
    gender: ProductGender.mujer,
    initialQty: 20,
    costPriceCents: 1000,
    salePriceCents: 2500, // $25.00
  );

  return (
    db: db,
    adminRepo: adminRepo,
    invRepo: invRepo,
    salesRepo: salesRepo,
    productId: productId,
    purchaseId: purchaseId,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Plantillas WhatsApp por módulo (CRUD, filtrado, protección de base y compatibilidad backup v2)',
    () async {
      final env = await _setupEnv();
      addTearDown(env.db.close);

      final seeded = await env.adminRepo.watchMessageTemplates().first;
      expect(seeded.length, 5);

      final salePending = seeded.firstWhere(
        (t) => t.templateKey == MessageTemplateKey.salePending,
      );
      final paymentReminder = seeded.firstWhere(
        (t) => t.templateKey == MessageTemplateKey.paymentReminder,
      );
      expect(salePending.targetModule, TemplateModule.ventas);
      expect(paymentReminder.targetModule, TemplateModule.cobros);

      // Crear plantilla personalizada para AMBOS
      final customId = await env.adminRepo.createMessageTemplate(
        title: 'Saludo VIP',
        body: 'Hola {cliente}, gracias por confiar en *{negocio}*',
        targetModule: TemplateModule.ambos,
      );

      final afterCreate = await env.adminRepo.watchMessageTemplates().first;
      final ventasTemplates = afterCreate
          .where(
            (t) =>
                t.isActive &&
                TemplateModule.matches(t.targetModule, TemplateModule.ventas),
          )
          .toList();
      final cobrosTemplates = afterCreate
          .where(
            (t) =>
                t.isActive &&
                TemplateModule.matches(t.targetModule, TemplateModule.cobros),
          )
          .toList();

      expect(ventasTemplates.any((t) => t.id == customId), isTrue);
      expect(cobrosTemplates.any((t) => t.id == customId), isTrue);
      expect(
        ventasTemplates.any(
          (t) => t.templateKey == MessageTemplateKey.paymentReminder,
        ),
        isFalse,
      );
      expect(
        cobrosTemplates.any(
          (t) => t.templateKey == MessageTemplateKey.salePending,
        ),
        isFalse,
      );

      // Reasignar plantilla personalizada solo a COBROS
      await env.adminRepo.updateMessageTemplate(
        id: customId,
        title: 'Cobro VIP',
        body: 'Hola {cliente}, saldo {saldo}',
        targetModule: TemplateModule.cobros,
        isActive: true,
      );
      final updated = (await env.adminRepo.watchMessageTemplates().first)
          .firstWhere((t) => t.id == customId);
      expect(updated.targetModule, TemplateModule.cobros);

      // Plantilla base no se puede eliminar; personalizada sí
      await expectLater(
        () => env.adminRepo.deleteMessageTemplate(salePending.id),
        throwsStateError,
      );
      await env.adminRepo.deleteMessageTemplate(customId);
      final afterDelete = await env.adminRepo.watchMessageTemplates().first;
      expect(afterDelete.any((t) => t.id == customId), isFalse);

      // Compatibilidad con backup v2 sin columna targetModule
      final media = _MemMedia();
      final backupSvc = BackupService(env.db, media);
      final exported = await backupSvc.buildBackupZip();
      final decoded = ZipDecoder().decodeBytes(exported.zipBytes);
      final snapshotEntry = decoded.findFile('database_snapshot.json')!;
      final snapshotJson =
          jsonDecode(utf8.decode(snapshotEntry.content as List<int>))
              as Map<String, dynamic>;
      for (final row in (snapshotJson['message_templates'] as List)) {
        (row as Map<String, dynamic>).remove('targetModule');
      }

      final v2Archive = Archive();
      for (final f in decoded.files) {
        if (f.name == 'database_snapshot.json') {
          final bytes = utf8.encode(jsonEncode(snapshotJson));
          v2Archive.addFile(ArchiveFile(f.name, bytes.length, bytes));
        } else {
          v2Archive.addFile(f);
        }
      }
      final v2Zip = Uint8List.fromList(ZipEncoder().encode(v2Archive));
      await backupSvc.restoreFromZip(v2Zip);

      final restoredTemplates =
          await env.adminRepo.watchMessageTemplates().first;
      expect(
        restoredTemplates
            .firstWhere((t) => t.templateKey == MessageTemplateKey.salePending)
            .targetModule,
        TemplateModule.ventas,
      );
      expect(
        restoredTemplates
            .firstWhere(
              (t) => t.templateKey == MessageTemplateKey.paymentReminder,
            )
            .targetModule,
        TemplateModule.cobros,
      );
    },
  );

  test(
    'Cobros pendientes incluyen diferidos y pago único pendiente (1 fila por venta) ordenados por fecha más cercana',
    () async {
      final env = await _setupEnv();
      addTearDown(env.db.close);

      final cOverdue = await env.adminRepo.saveCustomer(
        name: 'Ana Vencida',
        phoneCountryCode: '+593',
      );
      final cToday = await env.adminRepo.saveCustomer(
        name: 'Beto Hoy',
        phoneCountryCode: '+593',
      );
      final cFuture = await env.adminRepo.saveCustomer(
        name: 'Carla Futura',
        phoneCountryCode: '+593',
      );
      final cPaid = await env.adminRepo.saveCustomer(
        name: 'Diana Pagada',
        phoneCountryCode: '+593',
      );

      CartLineInput makeLine() => CartLineInput(
            productId: env.productId,
            purchaseId: env.purchaseId,
            productName: 'Blusa Satinada',
            purchaseName: 'STOCK 1',
            purchaseAllowsPartialPayments: true,
            unitCostCents: 1000,
            originalUnitPriceCents: 2500,
            finalUnitPriceCents: 2500,
            quantity: 1,
            maxAvailableQty: 20,
          );

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      // 1. Diferido futuro (en 10 y 25 días)
      await env.salesRepo.saveSale(
        customerId: cFuture,
        lines: [makeLine()],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: true,
        installmentPlan: [
          InstallmentPlanInput(
            dueDate: today.add(const Duration(days: 10)),
            amountCents: 1250,
          ),
          InstallmentPlanInput(
            dueDate: today.add(const Duration(days: 25)),
            amountCents: 1250,
          ),
        ],
      );

      // 2. Pago único pendiente (fecha de hoy)
      await env.salesRepo.saveSale(
        customerId: cToday,
        lines: [makeLine()],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: false,
      );

      // 3. Diferido vencido (hace 3 días y en 15 días) -> 1 sola fila usando la cuota vencida
      await env.salesRepo.saveSale(
        customerId: cOverdue,
        lines: [makeLine()],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: true,
        installmentPlan: [
          InstallmentPlanInput(
            dueDate: today.subtract(const Duration(days: 3)),
            amountCents: 1000,
          ),
          InstallmentPlanInput(
            dueDate: today.add(const Duration(days: 15)),
            amountCents: 1500,
          ),
        ],
      );

      // 4. Venta ya pagada (efectiva) -> NO debe aparecer en Cobros
      await env.salesRepo.saveSale(
        customerId: cPaid,
        lines: [makeLine()],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: false,
        initialPaymentMethod: PaymentMethod.efectivo,
        initialPaymentCents: 2500,
      );

      final all = await env.salesRepo.getSalesWithDetails();
      final pending = all.where((s) => s.hasPendingCollection).toList()
        ..sort(SaleWithDetails.compareByClosestCollectionDate);

      expect(pending.length, 3);
      expect(pending[0].customer.name, 'Ana Vencida');
      expect(pending[0].collectionUrgencyAt(now), CollectionUrgency.overdue);
      expect(pending[0].nextCollectionAmountCents, 1000);

      expect(pending[1].customer.name, 'Beto Hoy');
      expect(pending[1].isSinglePaymentPending, isTrue);
      expect(pending[1].collectionUrgencyAt(now), CollectionUrgency.today);

      expect(pending[2].customer.name, 'Carla Futura');
      expect(pending[2].collectionUrgencyAt(now), CollectionUrgency.upcoming);
      expect(pending[2].daysUntilCollectionAt(now), 10);
    },
  );

  testWidgets(
    'Separación UI: Ventas muestra Nota PNG/PDF sin Cobrar; Cobros muestra Cobrar/Abono sin Nota PNG/PDF y lista ordenada',
    (tester) async {
      final env = await tester.runAsync(_setupEnv);
      addTearDown(() => tester.runAsync(env!.db.close));

      final saleId = (await tester.runAsync(() async {
        final customerId = await env!.adminRepo.saveCustomer(
          name: 'Lucia Cliente',
          phoneCountryCode: '+593',
          phoneNumber: '0998887777',
        );
        return env.salesRepo.saveSale(
          customerId: customerId,
          lines: [
            CartLineInput(
              productId: env.productId,
              purchaseId: env.purchaseId,
              productName: 'Blusa Satinada',
              purchaseName: 'STOCK 1',
              purchaseAllowsPartialPayments: true,
              unitCostCents: 1000,
              originalUnitPriceCents: 2500,
              finalUnitPriceCents: 2500,
              quantity: 1,
              maxAvailableQty: 20,
            ),
          ],
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          shippingFeeCents: 0,
          isInstallment: true,
          installmentPlan: [
            InstallmentPlanInput(
              dueDate: DateTime.now().add(const Duration(days: 2)),
              amountCents: 1250,
            ),
            InstallmentPlanInput(
              dueDate: DateTime.now().add(const Duration(days: 10)),
              amountCents: 1250,
            ),
          ],
        );
      }))!;

      final allSales = (await tester.runAsync(
        () => env!.salesRepo.getSalesWithDetails(),
      ))!;
      final templates = (await tester.runAsync(
        () => env!.adminRepo.watchMessageTemplates().first,
      ))!;

      Future<void> pumpView(Widget home) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(env!.db),
              adminRepositoryProvider.overrideWithValue(env.adminRepo),
              inventoryRepositoryProvider.overrideWithValue(env.invRepo),
              salesRepositoryProvider.overrideWithValue(env.salesRepo),
              allSalesDetailsProvider.overrideWith((ref) async => allSales),
              messageTemplatesProvider.overrideWith(
                (ref) => Stream.value(templates),
              ),
            ],
            child: MaterialApp(home: home),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 80));
      }

      // 1. Detalle en módulo VENTAS
      await pumpView(
        SaleDetailView(
          saleId: saleId,
          contextMode: SaleDetailContext.sales,
        ),
      );

      expect(find.text('Nota PNG'), findsOneWidget);
      expect(find.text('Nota PDF'), findsOneWidget);
      expect(find.text('WhatsApp'), findsOneWidget);
      expect(find.text('Editar'), findsOneWidget);
      expect(find.text('Anular'), findsOneWidget);
      expect(find.text('Registrar abono'), findsNothing);
      expect(find.text('Confirmar pago'), findsNothing);
      expect(find.text('Cobrar'), findsNothing);

      // 2. Detalle en módulo COBROS
      await pumpView(
        SaleDetailView(
          saleId: saleId,
          contextMode: SaleDetailContext.collections,
        ),
      );

      expect(find.text('Registrar abono'), findsOneWidget);
      expect(find.text('WhatsApp'), findsOneWidget);
      expect(find.text('Nota PNG'), findsNothing);
      expect(find.text('Nota PDF'), findsNothing);
      expect(find.text('Editar'), findsNothing);
      expect(find.text('Anular'), findsNothing);

      // 3. Pantalla lista de Cobros muestra cliente y monto pendiente
      await pumpView(const Scaffold(body: CollectionsScreen()));

      expect(find.text('Lucia Cliente'), findsOneWidget);
      expect(find.text('\$25.00'), findsWidgets);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 20));
    },
  );
}
