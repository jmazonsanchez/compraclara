import 'dart:typed_data';

import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/backup_service.dart';
import 'package:compraclara/core/services/local_notification_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/services/whatsapp_service.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/data/repositories/inventory_repository.dart';
import 'package:compraclara/data/repositories/sales_repository.dart';
import 'package:compraclara/domain/models/sales_models.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Diferidos (hasta 6 cuotas con suma exacta), plantilla WhatsApp de compromiso y backup dd-MM-yyyy-HH-mm-ss',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final media = _MemMedia();
      final adminRepo = AdminRepository(db);
      final invRepo = InventoryRepository(db);
      final salesRepo = SalesRepository(db, invRepo, LocalNotificationService());

      await adminRepo.completeOnboarding(
        companyName: 'Brisa Vela',
        countryName: 'Ecuador',
        phoneCountryCode: '+593',
        phoneNumber: '0991112222',
        themeMode: 'light',
        themePaletteId: 'rosa_polvo',
      );
      await adminRepo.saveBankAccount(
        bankName: 'Banco Pichincha',
        accountType: 'Ahorros',
        accountNumber: '2200998877',
        holderName: 'Juan Perez',
        holderIdDoc: '1712345678',
        isPrimary: true,
      );

      final categories = await adminRepo.watchActiveCategories().first;
      final purchaseId = await invRepo.savePurchase(
        categoryId: categories.first.id,
        name: 'STOCK 1 - BLUSAS [13-12-2026]',
        purchaseDate: DateTime(2026, 12, 13),
        allowsPartialPayments: true,
        additionalExpensesCents: 0,
      );
      final productId = await invRepo.saveProduct(
        purchaseId: purchaseId,
        categoryId: categories.first.id,
        name: 'Vestido Gala',
        gender: ProductGender.mujer,
        initialQty: 5,
        costPriceCents: 3000,
        salePriceCents: 6000, // $60.00
      );
      final customerId = await adminRepo.saveCustomer(
        name: 'Ruth',
        phoneCountryCode: '+593',
        phoneNumber: '0991234567',
      );

      final cartLine = CartLineInput(
        productId: productId,
        purchaseId: purchaseId,
        productName: 'Vestido Gala',
        purchaseName: 'STOCK 1',
        purchaseAllowsPartialPayments: true,
        unitCostCents: 3000,
        originalUnitPriceCents: 6000,
        finalUnitPriceCents: 6000,
        quantity: 1,
        maxAvailableQty: 5,
      );

      // 1. Rechaza más de 6 diferidos
      await expectLater(
        () => salesRepo.saveSale(
          customerId: customerId,
          lines: [cartLine],
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          shippingFeeCents: 0,
          isInstallment: true,
          installmentPlan: List.generate(
            7,
            (i) => InstallmentPlanInput(
              dueDate: DateTime(2026, 12, 15 + i * 7),
              amountCents: i == 6 ? 600 : 900,
            ),
          ),
        ),
        throwsArgumentError,
      );

      // 2. Rechaza si la suma de diferidos != total venta ($50 != $60)
      await expectLater(
        () => salesRepo.saveSale(
          customerId: customerId,
          lines: [cartLine],
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          shippingFeeCents: 0,
          isInstallment: true,
          installmentPlan: [
            InstallmentPlanInput(dueDate: DateTime(2026, 12, 20), amountCents: 2500),
            InstallmentPlanInput(dueDate: DateTime(2027, 1, 5), amountCents: 2500),
          ],
        ),
        throwsArgumentError,
      );

      // 3. Acepta 6 diferidos exactos ($10 x 6 = $60)
      final saleId = await salesRepo.saveSale(
        customerId: customerId,
        lines: [cartLine],
        orderDiscountType: OrderDiscountType.none,
        orderDiscountValue: 0,
        shippingFeeCents: 0,
        isInstallment: true,
        installmentPlan: List.generate(
          6,
          (i) => InstallmentPlanInput(
            dueDate: DateTime(2026, 12, 20).add(Duration(days: i * 15)),
            amountCents: 1000,
          ),
        ),
      );

      var detail = (await salesRepo.getSaleDetail(saleId))!;
      expect(detail.installments.length, 6);
      expect(detail.installments.first.status, InstallmentStatus.pendiente);

      // 4. Plantilla WhatsApp de Compromiso de Pago / Diferidos
      final templates = await adminRepo.watchMessageTemplates().first;
      final commitTpl = templates.firstWhere(
        (t) => t.templateKey == MessageTemplateKey.installmentCommitment,
      );
      final config = await adminRepo.getConfig();
      final banks = await adminRepo.watchActiveBankAccounts().first;
      final rendered = WhatsAppTemplateRenderer.render(
        templateBody: commitTpl.body,
        saleDetail: detail,
        config: config,
        primaryBank: banks.first,
        focusInstallment: detail.installments.first,
      );
      expect(rendered, contains('20-12-2026'));
      expect(rendered, contains('\$10.00'));
      expect(rendered, contains('Cuota 1 de 6'));
      expect(rendered, contains('Banco Pichincha'));

      // 5. Cobrar Cuota 1 marca Cuota 1 PAGADO y avanza fecha a Cuota 2
      await salesRepo.registerPayment(
        saleId: saleId,
        amountCents: 1000,
        paymentMethod: PaymentMethod.efectivo,
      );
      detail = (await salesRepo.getSaleDetail(saleId))!;
      expect(detail.installments[0].status, InstallmentStatus.pagado);
      expect(detail.installments[1].status, InstallmentStatus.pendiente);
      expect(detail.sale.balanceDueCents, 5000);

      // 6. Backup .zip formato CompraClara_vX.Y.Z_MANUAL_dd-MM-yyyy-HH-mm-ss.zip y restauración de diferidos
      final backupSvc = BackupService(db, media);
      final exported = await backupSvc.buildBackupZip();
      expect(
        exported.fileName,
        matches(
          RegExp(
            r'^CompraClara_v\d+\.\d+\.\d+_MANUAL_\d{2}-\d{2}-\d{4}-\d{2}-\d{2}-\d{2}\.zip$',
          ),
        ),
      );

      final restored = await backupSvc.restoreFromZip(exported.zipBytes);
      expect(restored.restoredRecords, greaterThan(0));
      final detailAfterRestore = (await salesRepo.getSaleDetail(saleId))!;
      expect(detailAfterRestore.installments.length, 6);
      expect(detailAfterRestore.installments[0].status, InstallmentStatus.pagado);
    },
  );
}
