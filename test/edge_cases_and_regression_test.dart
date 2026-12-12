import 'dart:typed_data';

import 'package:compraclara/app.dart';
import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/backup_service.dart';
import 'package:compraclara/core/services/catalog_pdf_service.dart';
import 'package:compraclara/core/services/local_notification_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/services/receipt_and_report_service.dart';
import 'package:compraclara/core/services/security_service.dart';
import 'package:compraclara/core/services/whatsapp_service.dart';
import 'package:compraclara/core/utils/currency_formatter.dart';
import 'package:compraclara/core/utils/product_images_codec.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/providers/app_providers.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/data/repositories/inventory_repository.dart';
import 'package:compraclara/data/repositories/sales_repository.dart';
import 'package:compraclara/domain/models/sales_models.dart';
import 'package:compraclara/presentation/dashboard/dashboard_screen.dart';
import 'package:compraclara/presentation/security/lock_screen.dart';
import 'package:compraclara/presentation/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MemMediaStore implements MediaStorageService {
  final Map<String, Uint8List> files = {};

  @override
  Future<void> ensureDirectories() async {}

  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async =>
      saveBytes(
        bytes: rawBytes,
        folder: folder,
        fileName: customFileName ?? 'img.jpg',
      );

  @override
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  }) async {
    final path = '${folder.relativeDir}/$fileName';
    files[path] = bytes;
    return path;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async => files[relativePath];

  @override
  Future<void> deleteFile(String relativePath) async =>
      files.remove(relativePath);

  @override
  Future<List<String>> listFiles(MediaFolder folder) async {
    final prefix = '${folder.relativeDir}/';
    return files.keys.where((k) => k.startsWith(prefix)).toList()..sort();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Regresiones críticas y casos borde de negocio', () {
    late AppDatabase db;
    late AdminRepository adminRepo;
    late InventoryRepository invRepo;
    late SalesRepository salesRepo;
    late _MemMediaStore media;
    late SecurityService security;
    late BackupService backup;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      adminRepo = AdminRepository(db);
      invRepo = InventoryRepository(db);
      salesRepo = SalesRepository(db, invRepo, LocalNotificationService());
      media = _MemMediaStore();
      security = SecurityService(store: MemorySecureKeyStore());
      backup = BackupService(db, media, security: security);
      await db.getTableCounts();
    });

    tearDown(() async {
      await db.close();
    });

    test('Autocompletado de compra al agotarse stock y reapertura al anular o agregar', () async {
      final cats = await adminRepo.watchActiveCategories().first;
      final custId = await adminRepo.saveCustomer(
        name: 'Cliente Test',
        phoneCountryCode: '+593',
        phoneNumber: '0991112233',
      );

      final purchaseId = await invRepo.savePurchase(
        categoryId: cats.first.id,
        name: 'COMPRA 1 - BLUSAS [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: false,
        additionalExpensesCents: 0,
      );
      final prodId = await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: cats.first.id,
        name: 'Blusa Única',
        gender: ProductGender.mujer,
        initialQty: 2,
        costPriceCents: 800,
        salePriceCents: 1800,
      );

      // Vender las 2 unidades en efectivo -> compra debe autocompletarse
      final saleId = await salesRepo.saveSale(
        customerId: custId,
        lines: [
          CartLineInput(
            productId: prodId,
            purchaseId: purchaseId,
            productName: 'Blusa Única',
            purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
            purchaseAllowsPartialPayments: false,
            unitCostCents: 800,
            originalUnitPriceCents: 1800,
            finalUnitPriceCents: 1800,
            quantity: 2,
            maxAvailableQty: 2,
          ),
        ],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: false,
        initialPaymentMethod: PaymentMethod.efectivo,
        initialPaymentCents: 3600,
      );

      var summary = (await invRepo.getPurchaseSummaries())
          .firstWhere((s) => s.purchase.id == purchaseId);
      expect(summary.purchase.status, PurchaseStatus.completada);

      // Al anular la venta, vuelve el stock -> compra debe reabrirse automáticamente
      await salesRepo.cancelSale(saleId: saleId, reason: 'Devolución');
      summary = (await invRepo.getPurchaseSummaries())
          .firstWhere((s) => s.purchase.id == purchaseId);
      expect(summary.purchase.status, PurchaseStatus.habilitada);
      expect(summary.availableUnits, 2);

      // Si salen las 2 unidades por ajuste sin venta -> también autocompleta
      await invRepo.registerStockAdjustment(
        productId: prodId,
        adjustmentType: StockAdjustmentType.regalo,
        quantity: 2,
      );
      summary = (await invRepo.getPurchaseSummaries())
          .firstWhere((s) => s.purchase.id == purchaseId);
      expect(summary.purchase.status, PurchaseStatus.completada);

      // Si duplicamos o añadimos producto -> vuelve a HABILITADA
      await invRepo.duplicateProduct(prodId);
      summary = (await invRepo.getPurchaseSummaries())
          .firstWhere((s) => s.purchase.id == purchaseId);
      expect(summary.purchase.status, PurchaseStatus.habilitada);
    });

    test('Papelera: restaurar compra la rehabilita y protege conflictos de categoría y producto huérfano', () async {
      final catId = await adminRepo.createCategory('Temporada Verano');
      final purchaseId = await invRepo.savePurchase(
        categoryId: catId,
        name: 'COMPRA 1 - VERANO [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: false,
        additionalExpensesCents: 0,
      );
      final prodId = await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: catId,
        name: 'Vestido Playa',
        gender: ProductGender.mujer,
        initialQty: 3,
        costPriceCents: 1000,
        salePriceCents: 2500,
      );

      // Borrar producto y compra
      await invRepo.deleteProductLogical(prodId);
      await invRepo.softDeletePurchase(purchaseId);

      // Intentar restaurar producto con compra eliminada -> debe bloquearse
      await expectLater(
        adminRepo.restoreProduct(prodId),
        throwsA(isA<StateError>()),
      );

      // Restaurar compra -> debe volver con estado HABILITADA (no ANULADA)
      await adminRepo.restorePurchase(purchaseId);
      final summaries = await invRepo.getPurchaseSummaries();
      expect(summaries.first.purchase.status, PurchaseStatus.habilitada);

      // Ahora sí permite restaurar el producto
      await adminRepo.restoreProduct(prodId);
      final prods = await invRepo.getProductsWithStock(purchaseId: purchaseId);
      expect(prods.length, 1);

      // Conflicto de nombre al restaurar categoría
      await adminRepo.softDeleteCategory(catId);
      await adminRepo.createCategory('Temporada Verano');
      await expectLater(
        adminRepo.restoreCategory(catId),
        throwsA(isA<StateError>()),
      );
    });

    test('Validaciones estrictas de stock, edición PENDIENTE, sobrepago y cantidad inicial', () async {
      final cats = await adminRepo.watchActiveCategories().first;
      final custId = await adminRepo.saveCustomer(
        name: 'Ana',
        phoneCountryCode: '+593',
      );
      final purchaseId = await invRepo.savePurchase(
        categoryId: cats.first.id,
        name: 'COMPRA 1 - BLUSAS [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: true,
        additionalExpensesCents: 0,
      );
      final prodId = await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: cats.first.id,
        name: 'Blusa Lino',
        gender: ProductGender.mujer,
        initialQty: 4,
        costPriceCents: 900,
        salePriceCents: 2000,
      );

      // Líneas duplicadas del mismo producto superando stock (3 + 2 > 4) -> bloqueado
      await expectLater(
        salesRepo.saveSale(
          customerId: custId,
          lines: [
            CartLineInput(
              productId: prodId,
              purchaseId: purchaseId,
              productName: 'Blusa Lino',
              purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
              purchaseAllowsPartialPayments: true,
              unitCostCents: 900,
              originalUnitPriceCents: 2000,
              finalUnitPriceCents: 2000,
              quantity: 3,
              maxAvailableQty: 4,
            ),
            CartLineInput(
              productId: prodId,
              purchaseId: purchaseId,
              productName: 'Blusa Lino',
              purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
              purchaseAllowsPartialPayments: true,
              unitCostCents: 900,
              originalUnitPriceCents: 2000,
              finalUnitPriceCents: 2000,
              quantity: 2,
              maxAvailableQty: 4,
            ),
          ],
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          shippingFeeCents: 0,
          isInstallment: false,
        ),
        throwsA(isA<StateError>()),
      );

      // Crear venta PENDIENTE con 3 unidades
      final saleId = await salesRepo.saveSale(
        customerId: custId,
        lines: [
          CartLineInput(
            productId: prodId,
            purchaseId: purchaseId,
            productName: 'Blusa Lino',
            purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
            purchaseAllowsPartialPayments: true,
            unitCostCents: 900,
            originalUnitPriceCents: 2000,
            finalUnitPriceCents: 2000,
            quantity: 3,
            maxAvailableQty: 4,
          ),
        ],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: true,
        nextPaymentDate: DateTime.now().add(const Duration(days: 5)),
      );

      // No puede bajar initialQty a 2 porque hay 3 reservadas
      await expectLater(
        invRepo.saveProduct(
          id: prodId,
          purchaseId: purchaseId,
          categoryId: cats.first.id,
          name: 'Blusa Lino',
          gender: ProductGender.mujer,
          initialQty: 2,
          costPriceCents: 900,
          salePriceCents: 2000,
        ),
        throwsA(isA<StateError>()),
      );

      // Editar venta PENDIENTE subiendo de 3 a 4 unidades -> debe permitirlo
      await salesRepo.saveSale(
        editingSaleId: saleId,
        customerId: custId,
        lines: [
          CartLineInput(
            productId: prodId,
            purchaseId: purchaseId,
            productName: 'Blusa Lino',
            purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
            purchaseAllowsPartialPayments: true,
            unitCostCents: 900,
            originalUnitPriceCents: 2000,
            finalUnitPriceCents: 2000,
            quantity: 4,
            maxAvailableQty: 4,
          ),
        ],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: true,
        nextPaymentDate: DateTime.now().add(const Duration(days: 5)),
      );

      final prodStock = (await invRepo.getProductsWithStock(purchaseId: purchaseId)).first;
      expect(prodStock.reservedQty, 4);
      expect(prodStock.availableQty, 0);

      // Sobrepago en abono (> $80.00) -> rechazado
      await expectLater(
        salesRepo.registerPayment(
          saleId: saleId,
          amountCents: 9000,
          paymentMethod: PaymentMethod.efectivo,
        ),
        throwsA(isA<ArgumentError>()),
      );

      // Pagar abono válido de $30.00 -> pasa a EN_ABONOS y bloquea edición
      await salesRepo.registerPayment(
        saleId: saleId,
        amountCents: 3000,
        paymentMethod: PaymentMethod.efectivo,
        nextPaymentDate: DateTime.now().add(const Duration(days: 7)),
      );
      await expectLater(
        salesRepo.saveSale(
          editingSaleId: saleId,
          customerId: custId,
          lines: [
            CartLineInput(
              productId: prodId,
              purchaseId: purchaseId,
              productName: 'Blusa Lino',
              purchaseName: 'COMPRA 1 - BLUSAS [12-12-2026]',
              purchaseAllowsPartialPayments: true,
              unitCostCents: 900,
              originalUnitPriceCents: 2000,
              finalUnitPriceCents: 2000,
              quantity: 1,
              maxAvailableQty: 4,
            ),
          ],
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          shippingFeeCents: 0,
          isInstallment: true,
          nextPaymentDate: DateTime.now().add(const Duration(days: 5)),
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('Backup: rotación estricta a 5 copias, ZIP corrupto y anti-bloqueo PIN en dispositivo nuevo', () async {
      // Simular 7 copias automáticas con nombres distintos -> debe conservar exactamente 5
      for (var i = 1; i <= 7; i++) {
        await media.saveBytes(
          bytes: Uint8List.fromList([i]),
          folder: MediaFolder.autoBackups,
          fileName: 'CompraClara_Backup_20261212_000$i.zip',
        );
      }
      await backup.saveAutoBackupCopy();
      final remaining = await media.listFiles(MediaFolder.autoBackups);
      expect(remaining.length, AppConstants.maxAutoBackupsToKeep);

      // ZIP corrupto -> FormatException sin corromper la BD
      await expectLater(
        backup.restoreFromZip(Uint8List.fromList([1, 2, 3, 4])),
        throwsA(anything),
      );

      // Exportar desde Teléfono A con PIN activo
      await adminRepo.updateSecuritySettings(securityEnabled: true, biometricEnabled: true);
      final exported = await backup.buildBackupZip();

      // Restaurar en Teléfono B (sin PIN en SecureStorage) -> debe desactivar securityEnabled
      final freshSecurity = SecurityService(store: MemorySecureKeyStore());
      final phoneBBackup = BackupService(db, media, security: freshSecurity);
      await phoneBBackup.restoreFromZip(exported.zipBytes);
      final restoredCfg = await adminRepo.getConfig();
      expect(restoredCfg!.securityEnabled, isFalse);
      expect(restoredCfg.biometricEnabled, isFalse);
    });

    test('WhatsApp Ecuador (+593 sin cero inicial), coma decimal y PDF multipágina en español', () async {
      expect(
        AssistedWhatsAppService.normalizePhoneForWaMe('+593', '099 123-4567'),
        '593991234567',
      );
      expect(
        AssistedWhatsAppService.normalizePhoneForWaMe('+593', '593991234567'),
        '593991234567',
      );
      expect(CurrencyFormatter.parseToCents('12,50'), 1250);
      expect(CurrencyFormatter.parseToCents(r'$ 19,99'), 1999);

      // Generar PDF con 18 líneas y tildes/ñ (MultiPage)
      final cats = await adminRepo.watchActiveCategories().first;
      final custId = await adminRepo.saveCustomer(
        name: 'María Peña Álava',
        phoneCountryCode: '+593',
        phoneNumber: '0991234567',
      );
      final purchaseId = await invRepo.savePurchase(
        categoryId: cats.first.id,
        name: 'COMPRA 1 - DISEÑO ESPAÑOL [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: false,
        additionalExpensesCents: 500,
      );

      final lines = <CartLineInput>[];
      for (var i = 1; i <= 18; i++) {
        final pid = await invRepo.saveProduct(
          purchaseId: purchaseId,
          categoryId: cats.first.id,
          name: 'Sérum Facial Baño de Oro #$i',
          gender: ProductGender.mujer,
          initialQty: 2,
          costPriceCents: 500,
          salePriceCents: 1200,
        );
        lines.add(
          CartLineInput(
            productId: pid,
            purchaseId: purchaseId,
            productName: 'Sérum Facial Baño de Oro #$i',
            purchaseName: 'COMPRA 1 - DISEÑO ESPAÑOL [12-12-2026]',
            purchaseAllowsPartialPayments: false,
            unitCostCents: 500,
            originalUnitPriceCents: 1200,
            finalUnitPriceCents: 1200,
            quantity: 1,
            maxAvailableQty: 2,
          ),
        );
      }

      final saleId = await salesRepo.saveSale(
        customerId: custId,
        lines: lines,
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 300,
        isInstallment: false,
        initialPaymentMethod: PaymentMethod.efectivo,
        initialPaymentCents: 18 * 1200 + 300,
      );

      final cfg = await adminRepo.getConfig();
      final detail = (await salesRepo.getSaleDetail(saleId))!;
      final prods = await invRepo.getProductsWithStock(purchaseId: purchaseId);
      final summary = (await invRepo.getPurchaseSummaries()).first;

      final receiptPdf = await ReceiptAndReportService.buildSaleReceiptPdf(
        detail: detail,
        config: cfg,
        media: media,
      );
      final catalogPdf = await CatalogPdfService.buildCatalogPdf(
        config: cfg,
        items: prods,
        media: media,
      );
      final reportPdf = await ReceiptAndReportService.buildPurchaseReportPdf(
        summary: summary,
        products: prods,
        sales: [detail],
        config: cfg,
      );

      expect(receiptPdf.length, greaterThan(1000));
      expect(catalogPdf.length, greaterThan(1000));
      expect(reportPdf.length, greaterThan(1000));
    });

    test('Múltiples imágenes por producto: códec compatible, guardado y respaldo .zip completo', () async {
      expect(ProductImagesCodec.parse(null), isEmpty);
      expect(ProductImagesCodec.parse('media/products/a.jpg'), ['media/products/a.jpg']);

      final p1 = await media.saveBytes(
        bytes: Uint8List.fromList([10, 20, 30]),
        folder: MediaFolder.products,
        fileName: 'foto1.jpg',
      );
      final p2 = await media.saveBytes(
        bytes: Uint8List.fromList([40, 50, 60]),
        folder: MediaFolder.products,
        fileName: 'foto2.jpg',
      );
      final p3 = await media.saveBytes(
        bytes: Uint8List.fromList([70, 80, 90]),
        folder: MediaFolder.products,
        fileName: 'foto3.jpg',
      );

      final encoded = ProductImagesCodec.encode([p1, p2, p3]);
      expect(ProductImagesCodec.parse(encoded), [p1, p2, p3]);
      expect(ProductImagesCodec.primary(encoded), p1);

      final cats = await adminRepo.watchActiveCategories().first;
      final purchaseId = await invRepo.savePurchase(
        categoryId: cats.first.id,
        name: 'COMPRA 1 - MULTIFOTO [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: false,
        additionalExpensesCents: 0,
      );
      await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: cats.first.id,
        name: 'Vestido Gala',
        gender: ProductGender.mujer,
        initialQty: 2,
        costPriceCents: 1200,
        salePriceCents: 2800,
        imagePath: encoded,
      );

      // Exportar backup debe empaquetar las 3 imágenes del producto
      final exported = await backup.buildBackupZip();
      expect(exported.mediaCount, 3);

      // Limpiar media y restaurar desde .zip -> deben volver las 3 fotos
      media.files.clear();
      final restored = await backup.restoreFromZip(exported.zipBytes);
      expect(restored.restoredMediaFiles, 3);
      expect(await media.readBytes(p1), isNotNull);
      expect(await media.readBytes(p2), isNotNull);
      expect(await media.readBytes(p3), isNotNull);
    });

    test('Plantilla de venta incluye compra, valores, efectivo/transferencia y datos bancarios completos', () async {
      await adminRepo.completeOnboarding(
        companyName: 'Boutique Sol',
        countryName: 'Ecuador',
        phoneCountryCode: '+593',
        phoneNumber: '0991112233',
        themeMode: 'light',
        themePaletteId: AppPastelPalette.pastelRose.id,
      );
      await adminRepo.saveBankAccount(
        bankName: 'Banco Pichincha',
        accountType: 'Ahorros',
        accountNumber: '2200998877',
        holderName: 'Juan Pérez',
        holderIdDoc: '1712345678',
        isPrimary: true,
      );
      final bank = (await adminRepo.watchActiveBankAccounts().first).first;
      final cats = await adminRepo.watchActiveCategories().first;
      final custId = await adminRepo.saveCustomer(
        name: 'Sofía',
        phoneCountryCode: '+593',
        phoneNumber: '0991234567',
      );
      final purchaseId = await invRepo.savePurchase(
        categoryId: cats.first.id,
        name: 'STOCK 1 - BLUSAS [12-12-2026]',
        purchaseDate: DateTime(2026, 12, 12),
        allowsPartialPayments: false,
        additionalExpensesCents: 0,
      );
      final prodId = await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: cats.first.id,
        name: 'Blusa Perla',
        gender: ProductGender.mujer,
        initialQty: 3,
        costPriceCents: 700,
        salePriceCents: 1850,
      );
      final saleId = await salesRepo.saveSale(
        customerId: custId,
        lines: [
          CartLineInput(
            productId: prodId,
            purchaseId: purchaseId,
            productName: 'Blusa Perla',
            purchaseName: 'STOCK 1 - BLUSAS [12-12-2026]',
            purchaseAllowsPartialPayments: false,
            unitCostCents: 700,
            originalUnitPriceCents: 1850,
            finalUnitPriceCents: 1850,
            quantity: 2,
            maxAvailableQty: 3,
          ),
        ],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 300,
        isInstallment: false,
      );

      final detail = (await salesRepo.getSaleDetail(saleId))!;
      final templates = await adminRepo.watchMessageTemplates().first;
      final tpl = templates
          .firstWhere((t) => t.templateKey == MessageTemplateKey.salePending);
      final rendered = WhatsAppTemplateRenderer.render(
        templateBody: tpl.body,
        saleDetail: detail,
        config: await adminRepo.getConfig(),
        primaryBank: bank,
      );

      expect(rendered, contains('acabas de realizar tu compra'));
      expect(rendered, contains('Boutique Sol'));
      expect(rendered, contains(r'$37.00'));
      expect(rendered, contains(r'$3.00'));
      expect(rendered, contains(r'$40.00'));
      expect(rendered, contains('Efectivo'));
      expect(rendered, contains('Transferencia'));
      expect(rendered, contains('Banco Pichincha'));
      expect(rendered, contains('Ahorros'));
      expect(rendered, contains('2200998877'));
      expect(rendered, contains('Juan Pérez'));
      expect(rendered, contains('1712345678'));
    });
  });

  group('Pruebas de UI crítica: LockScreen global y Dashboard solo completadas', () {
    testWidgets('LockScreen cubre rutas empujadas y desbloquea al ingresar PIN correcto', (tester) async {
      late AppDatabase db;
      late AdminRepository adminRepo;
      late _MemMediaStore media;
      late SecurityService security;

      await tester.runAsync(() async {
        db = AppDatabase(NativeDatabase.memory());
        adminRepo = AdminRepository(db);
        media = _MemMediaStore();
        security = SecurityService(store: MemorySecureKeyStore());

        await db.getTableCounts();
        await adminRepo.completeOnboarding(
          companyName: 'Boutique Seguridad',
          countryName: 'Ecuador',
          phoneCountryCode: '+593',
          phoneNumber: '0991112233',
          themeMode: 'dark',
          themePaletteId: AppPastelPalette.pastelLavender.id,
        );
        await security.setupPin(pin: '2468', recoveryAnswer: 'quito');
        await adminRepo.updateSecuritySettings(
          securityEnabled: true,
          recoveryQuestion: '¿Ciudad?',
        );
      });

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          mediaStorageProvider.overrideWithValue(media),
          securityServiceProvider.overrideWithValue(security),
          localNotificationServiceProvider
              .overrideWithValue(LocalNotificationService()),
        ],
      );

      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const CompraClaraApp(),
        ),
      );
      await tester.runAsync(() async {
        await container.read(appBootstrapProvider.future);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Al iniciar con PIN activo, LockScreen debe estar visible cubriendo todo
      expect(find.byType(LockScreen), findsOneWidget);

      // Ingresar PIN correcto 2468 y confirmar
      await tester.tap(find.text('2'));
      await tester.tap(find.text('4'));
      await tester.tap(find.text('6'));
      await tester.tap(find.text('8'));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.check_rounded));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(LockScreen), findsNothing);
      expect(find.textContaining('Boutique Seguridad'), findsWidgets);

      // Bloquear manualmente de nuevo -> vuelve a cubrir todo
      container.read(appLockProvider.notifier).lock();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(LockScreen), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(() => db.close());
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    testWidgets('Dashboard ofrece botón Ver compras completadas cuando no quedan habilitadas', (tester) async {
      late AppDatabase db;
      late _MemMediaStore media;

      await tester.runAsync(() async {
        db = AppDatabase(NativeDatabase.memory());
        final adminRepo = AdminRepository(db);
        final invRepo = InventoryRepository(db);
        media = _MemMediaStore();

        await db.getTableCounts();
        final cats = await adminRepo.watchActiveCategories().first;
        final pid = await invRepo.savePurchase(
          categoryId: cats.first.id,
          name: 'COMPRA 1 - BLUSAS [12-12-2026]',
          purchaseDate: DateTime(2026, 12, 12),
          allowsPartialPayments: false,
          additionalExpensesCents: 0,
        );
        await invRepo.updatePurchaseStatus(pid, PurchaseStatus.completada);
      });

      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            mediaStorageProvider.overrideWithValue(media),
            securityServiceProvider.overrideWithValue(
              SecurityService(store: MemorySecureKeyStore()),
            ),
            localNotificationServiceProvider
                .overrideWithValue(LocalNotificationService()),
          ],
          child: MaterialApp(
            theme: AppTheme.buildTheme(
              AppPastelPalette.pastelRose,
              brightness: Brightness.dark,
            ),
            home: const Scaffold(body: DashboardScreen()),
          ),
        ),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 80)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.textContaining('Ver stocks completados (1)'), findsOneWidget);
      await tester.tap(find.textContaining('Ver stocks completados (1)'));
      await tester.pump(const Duration(milliseconds: 250));

      // Ahora muestra el análisis de la compra completada y aviso de inversión 0
      expect(find.text('Inversión Total'), findsOneWidget);
      expect(
        find.textContaining('Agrega productos o gastos adicionales'),
        findsOneWidget,
      );

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(() => db.close());
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });
}
