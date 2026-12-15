import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:compraclara/core/services/catalog_pdf_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/utils/product_images_codec.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/domain/models/inventory_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

class _InMemoryMedia implements MediaStorageService {
  final Map<String, Uint8List> _store = {};

  @override
  Future<void> ensureDirectories() async {}

  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async {
    final key = '${folder.relativeDir}/${customFileName ?? _store.length}.jpg';
    _store[key] = rawBytes;
    return key;
  }

  @override
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  }) async {
    final key = '${folder.relativeDir}/$fileName';
    _store[key] = bytes;
    return key;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async =>
      _store[relativePath];

  @override
  Future<void> deleteFile(String relativePath) async =>
      _store.remove(relativePath);

  @override
  Future<List<String>> listFiles(MediaFolder folder) async => _store.keys
      .where((k) => k.startsWith('${folder.relativeDir}/'))
      .toList();
}

Uint8List _makeSampleJpg(int r, int g, int b, {int w = 240, int h = 300}) {
  final image = img.Image(width: w, height: h);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final shade = ((y / h) * 35).round();
      image.setPixelRgba(
        x,
        y,
        (r - shade).clamp(0, 255),
        (g - shade).clamp(0, 255),
        (b - shade).clamp(0, 255),
        255,
      );
    }
  }
  return Uint8List.fromList(img.encodeJpg(image, quality: 85));
}

ProductWithStock _makeProduct(
  int id,
  String name,
  String category,
  List<String> paths, {
  int priceCents = 1850,
  int available = 5,
}) {
  const now = '2026-12-14T15:00:00';
  return ProductWithStock(
    product: ProductRow(
      id: id,
      uuid: 'uuid-$id',
      purchaseId: 1,
      categoryId: id,
      name: name,
      gender: 'MUJER',
      size: 'M',
      color: 'Rosa Pastel',
      brand: 'Brisa',
      initialQty: available,
      costPriceCents: 600,
      salePriceCents: priceCents,
      imagePath: ProductImagesCodec.encode(paths),
      isPublicCatalog: true,
      isDeleted: false,
      createdAt: now,
      updatedAt: now,
    ),
    purchaseName: 'STOCK 1 - $category [14-12-2026]',
    purchaseStatus: 'HABILITADA',
    purchaseAllowsPartialPayments: false,
    categoryName: category,
    reservedQty: 0,
    soldQty: 0,
    adjustedOutQty: 0,
    activeSalesCount: 0,
  );
}

BusinessConfigRow _makeConfig(String paletteId, String? logoPath) {
  const now = '2026-12-14T15:00:00';
  return BusinessConfigRow(
    id: 1,
    onboardingCompleted: true,
    companyName: 'Brisa Vela Boutique',
    logoPath: logoPath,
    countryName: 'Ecuador',
    phoneCountryCode: '+593',
    phoneNumber: '0991234567',
    currencyCode: 'USD',
    address: 'Quito, Ecuador',
    socialLinks: '@brisavela.ec',
    thankYouMessage: '¡Gracias por elegir Brisa Vela! Envíos a todo el país.',
    themeMode: 'light',
    themePaletteId: paletteId,
    privacyHideAmounts: false,
    securityEnabled: false,
    biometricEnabled: false,
    autoLockSeconds: 0,
    autoBackupFrequencyDays: 7,
    reminderHour: 9,
    updatedAt: now,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Catálogo Celular 9:16 embebe todas las fotos (1, 3 y 6), portada, cierre, temas pastel y enlaces WhatsApp',
    () async {
      final media = _InMemoryMedia();
      final logoBytes = File('assets/images/app_logo.png').readAsBytesSync();
      final logoPath = await media.saveBytes(
        bytes: logoBytes,
        folder: MediaFolder.logo,
        fileName: 'company_logo.png',
      );
      final p1 = await media.saveBytes(
        bytes: _makeSampleJpg(232, 160, 180),
        folder: MediaFolder.products,
        fileName: 'p1.jpg',
      );
      final p2 = await media.saveBytes(
        bytes: _makeSampleJpg(186, 165, 224),
        folder: MediaFolder.products,
        fileName: 'p2.jpg',
      );
      final p3 = await media.saveBytes(
        bytes: _makeSampleJpg(150, 210, 195),
        folder: MediaFolder.products,
        fileName: 'p3.jpg',
      );
      final p4 = await media.saveBytes(
        bytes: _makeSampleJpg(240, 185, 160),
        folder: MediaFolder.products,
        fileName: 'p4.jpg',
      );

      final items = [
        _makeProduct(1, 'Blusa Satinada Perla', 'Blusas', [p1],
            priceCents: 2200, available: 2),
        _makeProduct(2, 'Vestido Midi Lavanda', 'Vestidos', [p2, p3, p4],
            priceCents: 3450, available: 5),
        _makeProduct(
          3,
          'Set Labial & Gloss Brillo',
          'Belleza',
          [p3, p1, p2, p4, p1, p2],
          priceCents: 1400,
          available: 1,
        ),
      ];

      for (final paletteId in [
        'pastel_rose',
        'pastel_lavender',
        'pastel_mint',
        'pastel_peach',
      ]) {
        final pdfBytes = await CatalogPdfService.buildCatalogPdf(
          config: _makeConfig(paletteId, logoPath),
          media: media,
          items: items,
          title: 'Colección Diciembre 2026',
          includeCoverAndClosing: true,
          groupByCategory: true,
        );

        expect(pdfBytes.length, greaterThan(10000));
        final ascii = latin1.decode(pdfBytes, allowInvalid: true);
        expect(ascii, contains('https://wa.me/593991234567'));
        final imageCount = RegExp(r'/Subtype\s*/Image').allMatches(ascii).length;
        expect(imageCount, greaterThanOrEqualTo(10));
      }
    },
  );
}
