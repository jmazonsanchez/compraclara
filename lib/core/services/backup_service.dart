import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';

import '../../data/database/app_database.dart';
import '../constants/app_constants.dart';
import '../utils/date_formatter.dart';
import '../utils/product_images_codec.dart';
import 'media_storage_service.dart';
import 'security_service.dart';

class BackupExportResult {
  const BackupExportResult({
    required this.fileName,
    required this.zipBytes,
    required this.mediaCount,
    required this.totalRecords,
  });

  final String fileName;
  final Uint8List zipBytes;
  final int mediaCount;
  final int totalRecords;
}

class BackupRestoreResult {
  const BackupRestoreResult({
    required this.restoredRecords,
    required this.restoredMediaFiles,
    required this.preventiveBackupPath,
  });

  final int restoredRecords;
  final int restoredMediaFiles;
  final String preventiveBackupPath;
}

/// Servicio portable de Respaldo y Restauración `.zip` (Manual y Automático).
/// Empaqueta `manifest.json`, `database_snapshot.json` (las 11 tablas completas)
/// y toda la carpeta `media/` (logo, fotos de productos y comprobantes).
class BackupService {
  BackupService(this._db, this._media, {this.security});

  final AppDatabase _db;
  final MediaStorageService _media;
  final SecurityService? security;

  Future<BackupExportResult> buildBackupZip({bool isAutomatic = false}) async {
    final configs = await _db.select(_db.businessConfigs).get();
    final banks = await _db.select(_db.bankAccounts).get();
    final templates = await _db.select(_db.messageTemplates).get();
    final categories = await _db.select(_db.categories).get();
    final purchases = await _db.select(_db.purchases).get();
    final products = await _db.select(_db.products).get();
    final adjustments = await _db.select(_db.stockAdjustments).get();
    final customers = await _db.select(_db.customers).get();
    final sales = await _db.select(_db.sales).get();
    final saleItems = await _db.select(_db.saleItems).get();
    final salePayments = await _db.select(_db.salePayments).get();
    final saleInstallments = await _db.select(_db.saleInstallments).get();

    final snapshot = <String, dynamic>{
      'business_config': configs.map((e) => e.toJson()).toList(),
      'bank_accounts': banks.map((e) => e.toJson()).toList(),
      'message_templates': templates.map((e) => e.toJson()).toList(),
      'categories': categories.map((e) => e.toJson()).toList(),
      'purchases': purchases.map((e) => e.toJson()).toList(),
      'products': products.map((e) => e.toJson()).toList(),
      'stock_adjustments': adjustments.map((e) => e.toJson()).toList(),
      'customers': customers.map((e) => e.toJson()).toList(),
      'sales': sales.map((e) => e.toJson()).toList(),
      'sale_items': saleItems.map((e) => e.toJson()).toList(),
      'sale_payments': salePayments.map((e) => e.toJson()).toList(),
      'sale_installments': saleInstallments.map((e) => e.toJson()).toList(),
    };

    final totalRecords = configs.length +
        banks.length +
        templates.length +
        categories.length +
        purchases.length +
        products.length +
        adjustments.length +
        customers.length +
        sales.length +
        saleItems.length +
        salePayments.length +
        saleInstallments.length;

    // Recolectar rutas relativas únicas de imágenes
    final mediaPaths = <String>{};
    for (final c in configs) {
      if (c.logoPath != null && c.logoPath!.isNotEmpty) {
        mediaPaths.add(c.logoPath!);
      }
    }
    for (final p in products) {
      for (final imgPath in ProductImagesCodec.parse(p.imagePath)) {
        mediaPaths.add(imgPath);
      }
    }
    for (final pay in salePayments) {
      if (pay.receiptImagePath != null && pay.receiptImagePath!.isNotEmpty) {
        mediaPaths.add(pay.receiptImagePath!);
      }
    }

    final archive = Archive();
    var mediaCount = 0;
    for (final relPath in mediaPaths) {
      final bytes = await _media.readBytes(relPath);
      if (bytes != null && bytes.isNotEmpty) {
        archive.addFile(ArchiveFile(relPath, bytes.length, bytes));
        mediaCount += 1;
      }
    }

    final now = DateTime.now();
    final manifest = <String, dynamic>{
      'app': AppConstants.appName,
      'format': 'compraclara_universal_v1',
      'schemaVersion': _db.schemaVersion,
      'exportedAt': now.toUtc().toIso8601String(),
      'totalRecords': totalRecords,
      'mediaCount': mediaCount,
    };

    final manifestBytes = utf8.encode(jsonEncode(manifest));
    archive.addFile(
      ArchiveFile('manifest.json', manifestBytes.length, manifestBytes),
    );

    final snapshotBytes = utf8.encode(jsonEncode(snapshot));
    archive.addFile(
      ArchiveFile(
        'database_snapshot.json',
        snapshotBytes.length,
        snapshotBytes,
      ),
    );

    final zipData = ZipEncoder().encode(archive);
    final backupType = isAutomatic ? 'AUTO' : 'MANUAL';
    final fileName =
        'CompraClara_v${AppConstants.appVersion}_${backupType}_${DateFormatter.formatBackupTimestamp(now)}.zip';

    // Actualizar última fecha de backup en configuración
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        lastBackupAt: Value(now.toUtc().toIso8601String()),
        updatedAt: Value(now.toUtc().toIso8601String()),
      ),
    );

    return BackupExportResult(
      fileName: fileName,
      zipBytes: Uint8List.fromList(zipData),
      mediaCount: mediaCount,
      totalRecords: totalRecords,
    );
  }

  /// Guarda una copia rotativa local en `backups/auto/` conservando las últimas 5 copias.
  Future<String> saveAutoBackupCopy() async {
    final result = await buildBackupZip(isAutomatic: true);
    final savedPath = await _media.saveBytes(
      bytes: result.zipBytes,
      folder: MediaFolder.autoBackups,
      fileName: result.fileName,
    );
    await _pruneOldAutoBackups();
    return savedPath;
  }

  Future<void> _pruneOldAutoBackups() async {
    final files = await _media.listFiles(MediaFolder.autoBackups);
    final autoOnly = files
        .where((f) => !f.contains('PRE_RESTORE_'))
        .toList();
    if (autoOnly.length <= AppConstants.maxAutoBackupsToKeep) return;
    final excess = autoOnly.length - AppConstants.maxAutoBackupsToKeep;
    for (var i = 0; i < excess; i++) {
      await _media.deleteFile(autoOnly[i]);
    }
  }

  /// Verifica si ya venció el período configurado de respaldo automático/recordatorio.
  /// En una instalación nueva sin datos (0 compras, 0 ventas, 0 clientes) no molesta todavía.
  Future<bool> isBackupDue() async {
    final cfg = await (_db.select(
      _db.businessConfigs,
    )..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (cfg == null || cfg.autoBackupFrequencyDays <= 0) return false;
    if (cfg.lastBackupAt == null) {
      final hasPurchases =
          (await (_db.select(_db.purchases)..limit(1)).get()).isNotEmpty;
      final hasSales =
          (await (_db.select(_db.sales)..limit(1)).get()).isNotEmpty;
      final hasCustomers =
          (await (_db.select(_db.customers)..limit(1)).get()).isNotEmpty;
      return hasPurchases || hasSales || hasCustomers;
    }
    final last = DateTime.tryParse(cfg.lastBackupAt!);
    if (last == null) return true;
    final diff = DateTime.now().toUtc().difference(last).inDays;
    return diff >= cfg.autoBackupFrequencyDays;
  }

  /// Valida e importa un archivo `.zip` de CompraClara:
  /// 1. Verifica `manifest.json` y `database_snapshot.json`.
  /// 2. Crea un respaldo preventivo automático del estado actual antes de sobrescribir.
  /// 3. Restaura las 11 tablas en una transacción atómica respetando FKs + imágenes `media/`.
  Future<BackupRestoreResult> restoreFromZip(Uint8List zipBytes) async {
    final archive = ZipDecoder().decodeBytes(zipBytes);
    final manifestFile = archive.findFile('manifest.json');
    final snapshotFile = archive.findFile('database_snapshot.json');

    if (manifestFile == null || snapshotFile == null) {
      throw const FormatException(
        'El archivo .zip no es un respaldo válido de CompraClara (faltan manifest.json o database_snapshot.json).',
      );
    }

    final manifest =
        jsonDecode(utf8.decode(manifestFile.content as List<int>))
            as Map<String, dynamic>;
    if (manifest['app'] != AppConstants.appName &&
        manifest['app'] != 'CompraClara') {
      throw const FormatException(
        'El archivo seleccionado no pertenece a Compra Clara.',
      );
    }

    final snapshot =
        jsonDecode(utf8.decode(snapshotFile.content as List<int>))
            as Map<String, dynamic>;

    // 1. Respaldo preventivo automático antes de sobrescribir
    final preventive = await buildBackupZip();
    final preventivePath = await _media.saveBytes(
      bytes: preventive.zipBytes,
      folder: MediaFolder.autoBackups,
      fileName: 'PRE_RESTORE_${preventive.fileName}',
    );

    // 2. Restaurar tablas respetando orden de Foreign Keys
    var restoredCount = 0;
    await _db.transaction(() async {
      // Limpiar en orden inverso a dependencias FK
      await _db.delete(_db.saleInstallments).go();
      await _db.delete(_db.salePayments).go();
      await _db.delete(_db.saleItems).go();
      await _db.delete(_db.sales).go();
      await _db.delete(_db.stockAdjustments).go();
      await _db.delete(_db.products).go();
      await _db.delete(_db.purchases).go();
      await _db.delete(_db.customers).go();
      await _db.delete(_db.categories).go();
      await _db.delete(_db.bankAccounts).go();
      await _db.delete(_db.messageTemplates).go();
      await _db.delete(_db.businessConfigs).go();

      List<Map<String, dynamic>> rowsOf(String key) {
        final raw = snapshot[key];
        if (raw is! List) return const [];
        return raw.cast<Map<String, dynamic>>();
      }

      final hasLocalPin =
          security != null ? await security!.hasPinConfigured() : false;
      for (final row in rowsOf('business_config')) {
        var cfgRow = BusinessConfigRow.fromJson(row);
        // Evita bloquear al usuario si restaura un respaldo en un dispositivo nuevo sin PIN local.
        if (cfgRow.securityEnabled && !hasLocalPin) {
          cfgRow = cfgRow.copyWith(
            securityEnabled: false,
            biometricEnabled: false,
          );
        }
        await _db.into(_db.businessConfigs).insert(cfgRow);
        restoredCount++;
      }
      for (final row in rowsOf('message_templates')) {
        final normalized = Map<String, dynamic>.from(row);
        normalized.putIfAbsent(
          'targetModule',
          () => MessageTemplateKey.defaultModuleFor(
            (normalized['templateKey'] as String?) ?? '',
          ),
        );
        await _db
            .into(_db.messageTemplates)
            .insert(MessageTemplateRow.fromJson(normalized));
        restoredCount++;
      }
      for (final row in rowsOf('bank_accounts')) {
        await _db.into(_db.bankAccounts).insert(BankAccountRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('categories')) {
        await _db.into(_db.categories).insert(CategoryRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('customers')) {
        await _db.into(_db.customers).insert(CustomerRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('purchases')) {
        await _db.into(_db.purchases).insert(PurchaseRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('products')) {
        await _db.into(_db.products).insert(ProductRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('stock_adjustments')) {
        await _db
            .into(_db.stockAdjustments)
            .insert(StockAdjustmentRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('sales')) {
        await _db.into(_db.sales).insert(SaleRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('sale_items')) {
        await _db.into(_db.saleItems).insert(SaleItemRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('sale_payments')) {
        await _db.into(_db.salePayments).insert(SalePaymentRow.fromJson(row));
        restoredCount++;
      }
      for (final row in rowsOf('sale_installments')) {
        await _db
            .into(_db.saleInstallments)
            .insert(SaleInstallmentRow.fromJson(row));
        restoredCount++;
      }
    });

    // 3. Restaurar imágenes en media/
    var restoredMedia = 0;
    for (final file in archive.files) {
      if (!file.isFile) continue;
      if (!file.name.startsWith('media/')) continue;
      final parts = file.name.split('/');
      if (parts.length < 3) continue;
      final folder = MediaFolder.values
          .where((f) => f.relativeDir == '${parts[0]}/${parts[1]}')
          .firstOrNull;
      if (folder == null) continue;
      final fileName = parts.sublist(2).join('/');
      await _media.saveBytes(
        bytes: Uint8List.fromList(file.content as List<int>),
        folder: folder,
        fileName: fileName,
      );
      restoredMedia++;
    }

    return BackupRestoreResult(
      restoredRecords: restoredCount,
      restoredMediaFiles: restoredMedia,
      preventiveBackupPath: preventivePath,
    );
  }
}
