import 'dart:typed_data';

import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/backup_service.dart';
import 'package:compraclara/core/services/catalog_pdf_service.dart';
import 'package:compraclara/core/services/local_notification_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/services/receipt_and_report_service.dart';
import 'package:compraclara/core/services/whatsapp_service.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/data/repositories/inventory_repository.dart';
import 'package:compraclara/data/repositories/sales_repository.dart';
import 'package:compraclara/domain/models/inventory_models.dart';
import 'package:compraclara/domain/models/sales_models.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

class _FakeMediaStorage implements MediaStorageService {
  final Map<String, Uint8List> files = {};

  @override
  Future<void> ensureDirectories() async {}

  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async {
    final compressed = MediaStorageService.compressImageBytes(rawBytes);
    final name = MediaStorageService.generateJpgFileName(customFileName);
    return saveBytes(bytes: compressed, folder: folder, fileName: name);
  }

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

  late AppDatabase db;
  late AdminRepository adminRepo;
  late InventoryRepository invRepo;
  late SalesRepository salesRepo;
  late _FakeMediaStorage media;
  late BackupService backupService;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    media = _FakeMediaStorage();
    adminRepo = AdminRepository(db);
    invRepo = InventoryRepository(db);
    salesRepo = SalesRepository(db, invRepo, LocalNotificationService());
    backupService = BackupService(db, media);
  });

  tearDown(() async {
    await db.close();
  });

  test('Fases 2-4: Flujo contable completo (multi-compra, abonos, salidas, bloqueo borrado y Dashboard exacto)',
      () async {
    final cats = await adminRepo.watchActiveCategories().first;
    final blusasCat = cats.firstWhere((c) => c.name == 'Blusas').id;
    final bellezaCat = cats.firstWhere((c) => c.name == 'Belleza').id;

    // 1. Crear 2 compras habilitadas: Compra 1 permite abonos (+ $10 flete), Compra 2 no
    final p1 = await invRepo.savePurchase(
      categoryId: blusasCat,
      name: 'COMPRA 1 - BLUSAS [12-12-2026]',
      purchaseDate: DateTime(2026, 12, 12),
      allowsPartialPayments: true,
      additionalExpensesCents: 1000, // $10.00
      additionalExpensesNote: 'Flete proveedor',
    );
    final p2 = await invRepo.savePurchase(
      categoryId: bellezaCat,
      name: 'COMPRA 2 - BELLEZA [12-12-2026]',
      purchaseDate: DateTime(2026, 12, 12),
      allowsPartialPayments: false,
      additionalExpensesCents: 0,
    );

    // 2. Agregar productos: 5 blusas ($10 compra / $20 venta) y 4 sérums ($5 compra / $15 venta)
    final prodBlusa = await invRepo.saveProduct(
      purchaseId: p1,
      categoryId: blusasCat,
      name: 'Blusa Seda',
      gender: ProductGender.mujer,
      initialQty: 5,
      costPriceCents: 1000,
      salePriceCents: 2000,
    );
    final prodLibre = await invRepo.saveProduct(
      purchaseId: p1,
      categoryId: blusasCat,
      name: 'Blusa Error Registro',
      gender: ProductGender.mujer,
      initialQty: 2,
      costPriceCents: 800,
      salePriceCents: 1800,
    );
    final prodSerum = await invRepo.saveProduct(
      purchaseId: p2,
      categoryId: bellezaCat,
      name: 'Sérum Vit C',
      gender: ProductGender.unisex,
      initialQty: 4,
      costPriceCents: 500,
      salePriceCents: 1500,
    );

    // 3. Eliminar producto libre recalcula inversión (de $76 -> $60 en Compra 1)
    var summaries = await invRepo.getPurchaseSummaries();
    expect(
      summaries.firstWhere((s) => s.purchase.id == p1).totalInvestmentCents,
      5 * 1000 + 2 * 800 + 1000,
    );
    await invRepo.deleteProductLogical(prodLibre);
    summaries = await invRepo.getPurchaseSummaries();
    expect(
      summaries.firstWhere((s) => s.purchase.id == p1).totalInvestmentCents,
      5 * 1000 + 1000, // $60.00 exactos
    );

    // 4. Registrar salida sin venta (1 blusa uso propio) -> stock baja a 4, inversión sigue $60
    await invRepo.registerStockAdjustment(
      productId: prodBlusa,
      adjustmentType: StockAdjustmentType.usoPropio,
      quantity: 1,
      reason: 'Muestra',
    );
    var p1Stock = await invRepo.getProductsWithStock(purchaseId: p1);
    expect(p1Stock.single.availableQty, 4);

    // 5. Crear cliente y venta multi-compra (1 Blusa $20 + 1 Sérum $15 = $35, desc global $7 (20%), envío $4 aparte)
    final customerId = await adminRepo.saveCustomer(
      name: 'Sofía Mendoza',
      phoneCountryCode: '+593',
      phoneNumber: '0991112233',
    );

    // Verificar que abonos se bloquea cuando se mezcla compra que NO permite abonos
    await expectLater(
      () => salesRepo.saveSale(
        customerId: customerId,
        lines: [
          CartLineInput(
            productId: prodBlusa,
            purchaseId: p1,
            productName: 'Blusa Seda',
            purchaseName: 'COMPRA 1',
            purchaseAllowsPartialPayments: true,
            unitCostCents: 1000,
            originalUnitPriceCents: 2000,
            finalUnitPriceCents: 2000,
            quantity: 1,
            maxAvailableQty: 4,
          ),
          CartLineInput(
            productId: prodSerum,
            purchaseId: p2,
            productName: 'Sérum Vit C',
            purchaseName: 'COMPRA 2',
            purchaseAllowsPartialPayments: false,
            unitCostCents: 500,
            originalUnitPriceCents: 1500,
            finalUnitPriceCents: 1500,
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
      throwsStateError,
    );

    // Registrar venta multi-compra en PENDIENTE (reserva stock inmediato)
    final sale1Id = await salesRepo.saveSale(
      customerId: customerId,
      lines: [
        CartLineInput(
          productId: prodBlusa,
          purchaseId: p1,
          productName: 'Blusa Seda',
          purchaseName: 'COMPRA 1',
          purchaseAllowsPartialPayments: true,
          unitCostCents: 1000,
          originalUnitPriceCents: 2000,
          finalUnitPriceCents: 2000,
          quantity: 1,
          maxAvailableQty: 4,
        ),
        CartLineInput(
          productId: prodSerum,
          purchaseId: p2,
          productName: 'Sérum Vit C',
          purchaseName: 'COMPRA 2',
          purchaseAllowsPartialPayments: false,
          unitCostCents: 500,
          originalUnitPriceCents: 1500,
          finalUnitPriceCents: 1500,
          quantity: 1,
          maxAvailableQty: 4,
        ),
      ],
      orderDiscountType: OrderDiscountType.fixed,
      orderDiscountValue: 7.0, // $7.00 prorrateado: $4 a Blusa ($16 neto), $3 a Sérum ($12 neto)
      shippingFeeCents: 400, // $4.00 envío aparte -> gran total $32.00
      isInstallment: false,
    );

    // Bloquea eliminar producto que tiene venta asociada
    await expectLater(
      () => invRepo.deleteProductLogical(prodBlusa),
      throwsA(isA<ProductHasSalesException>()),
    );

    // Bloquea reducir cantidad_inicial por debajo de comprometidas (1 salida + 1 reservada = 2)
    await expectLater(
      () => invRepo.saveProduct(
        id: prodBlusa,
        purchaseId: p1,
        categoryId: blusasCat,
        name: 'Blusa Seda',
        gender: ProductGender.mujer,
        initialQty: 1,
        costPriceCents: 1000,
        salePriceCents: 2000,
      ),
      throwsStateError,
    );

    // Confirmar pago efectivo de venta 1 ($32.00) -> pasa a EFECTIVA
    await salesRepo.registerPayment(
      saleId: sale1Id,
      amountCents: 3200,
      paymentMethod: PaymentMethod.efectivo,
    );

    // Verificar Dashboard exacto de Compra 1 y Compra 2 (envío separado de ganancias!)
    summaries = await invRepo.getPurchaseSummaries();
    final s1 = summaries.firstWhere((s) => s.purchase.id == p1);
    final s2 = summaries.firstWhere((s) => s.purchase.id == p2);
    expect(s1.effectiveRevenueCents, 1600); // $20 - $4 prorrateado = $16.00 (sin envío)
    expect(s1.effectiveGrossProfitCents, 600); // $16 - $10 costo = $6.00
    expect(s1.netRealProfitCents, -400); // $6 bruta - $10 flete = -$4.00 neto aún
    expect(s1.adjustedOutUnits, 1);
    expect(s1.adjustmentsCostCents, 1000);
    expect(s2.effectiveRevenueCents, 1200); // $15 - $3 prorrateado = $12.00
    expect(s2.effectiveGrossProfitCents, 700); // $12 - $5 costo = $7.00

    // 6. Venta EN_ABONOS en Compra 1 (2 Blusas = $40.00), abono $15 -> EN_ABONOS -> abono $25 -> EFECTIVA
    final sale2Id = await salesRepo.saveSale(
      customerId: customerId,
      lines: [
        CartLineInput(
          productId: prodBlusa,
          purchaseId: p1,
          productName: 'Blusa Seda',
          purchaseName: 'COMPRA 1',
          purchaseAllowsPartialPayments: true,
          unitCostCents: 1000,
          originalUnitPriceCents: 2000,
          finalUnitPriceCents: 2000,
          quantity: 2,
          maxAvailableQty: 3,
        ),
      ],
      orderDiscountType: OrderDiscountType.none,
      orderDiscountValue: 0,
      shippingFeeCents: 0,
      isInstallment: true,
      nextPaymentDate: DateTime.now().add(const Duration(days: 3)),
      initialPaymentMethod: PaymentMethod.efectivo,
      initialPaymentCents: 1500,
    );

    var detail2 = (await salesRepo.getSaleDetail(sale2Id))!;
    expect(detail2.sale.status, SaleStatus.enAbonos);
    expect(detail2.sale.balanceDueCents, 2500);

    // Pagar saldo restante con transferencia + comprobante -> EFECTIVA
    await salesRepo.registerPayment(
      saleId: sale2Id,
      amountCents: 2500,
      paymentMethod: PaymentMethod.transferencia,
      receiptImagePath: 'media/receipts/demo.jpg',
    );
    detail2 = (await salesRepo.getSaleDetail(sale2Id))!;
    expect(detail2.sale.status, SaleStatus.efectiva);
    expect(detail2.sale.paymentMethodSummary, PaymentMethod.mixto);

    // Anular venta 2 -> devuelve stock (2 blusas) y reporta $40.00 cobrados previos
    final refunded = await salesRepo.cancelSale(
      saleId: sale2Id,
      reason: 'Devolución cliente',
    );
    expect(refunded, 4000);
    p1Stock = await invRepo.getProductsWithStock(purchaseId: p1);
    expect(p1Stock.single.availableQty, 3); // 5 - 1 salida - 1 venta1 = 3

    // 7. Verificar generación de Catálogo PDF, Nota PDF, Reporte CSV y plantilla WhatsApp
    final cfg = await adminRepo.getConfig();
    final catalogPdf = await CatalogPdfService.buildCatalogPdf(
      config: cfg,
      items: p1Stock,
      media: media,
    );
    expect(catalogPdf.length, greaterThan(500));

    final detail1 = (await salesRepo.getSaleDetail(sale1Id))!;
    final receiptPdf = await ReceiptAndReportService.buildSaleReceiptPdf(
      detail: detail1,
      config: cfg,
      media: media,
    );
    expect(receiptPdf.length, greaterThan(500));

    final csvBytes = ReceiptAndReportService.buildPurchaseReportCsv(
      summary: s1,
      products: p1Stock,
      sales: [detail1],
    );
    expect(csvBytes.length, greaterThan(100));

    expect(
      AssistedWhatsAppService.normalizePhoneForWaMe('+593', '099-111-2233'),
      '593991112233',
    );
  });

  test('Fase 5: Exportar y Restaurar Backup .zip completo (SQLite + imágenes)',
      () async {
    // Guardar logo simulado + negocio + categoría nueva
    final tinyImg = img.Image(width: 40, height: 40);
    img.fill(tinyImg, color: img.ColorRgb8(184, 84, 114));
    final logoPath = await media.saveCompressedImage(
      rawBytes: Uint8List.fromList(img.encodePng(tinyImg)),
      folder: MediaFolder.logo,
      customFileName: 'company_logo.jpg',
    );
    await adminRepo.completeOnboarding(
      companyName: 'Boutique Respaldo Test',
      logoPath: logoPath,
      countryName: 'Ecuador',
      phoneCountryCode: '+593',
      phoneNumber: '0990001122',
      themeMode: 'dark',
      themePaletteId: 'pastel_mint',
    );
    await adminRepo.createCategory('Carteras VIP');

    // Exportar backup .zip
    final exported = await backupService.buildBackupZip();
    expect(exported.mediaCount, 1);
    expect(exported.zipBytes.isNotEmpty, isTrue);

    // Modificar estado actual y borrar imagen para simular cambio de celular
    await adminRepo.updateCompanyProfile(
      companyName: 'Otro Nombre Temporal',
      countryName: 'Ecuador',
      phoneCountryCode: '+593',
      phoneNumber: '',
      thankYouMessage: 'Temp',
    );
    await media.deleteFile(logoPath);
    expect(await media.readBytes(logoPath), isNull);

    // Restaurar desde el .zip
    final restored = await backupService.restoreFromZip(exported.zipBytes);
    expect(restored.restoredRecords, greaterThan(5));
    expect(restored.restoredMediaFiles, 1);
    expect(restored.preventiveBackupPath, contains('PRE_RESTORE_'));

    // Verificar que empresa, tema, categoría y logo regresaron íntegros
    final cfg = await adminRepo.getConfig();
    expect(cfg!.companyName, 'Boutique Respaldo Test');
    expect(cfg.themePaletteId, 'pastel_mint');
    expect(await media.readBytes(logoPath), isNotNull);
    final activeCats = await adminRepo.watchActiveCategories().first;
    expect(activeCats.any((c) => c.name == 'Carteras VIP'), isTrue);
  });
}
