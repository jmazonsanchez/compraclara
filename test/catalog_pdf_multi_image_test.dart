import 'dart:convert';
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
    final key = '${folder.relativeDir}/${customFileName ?? _store.length}.png';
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

// Imagen JPG real válida generada con el paquete `image`
final _tinyPng = Uint8List.fromList(
  img.encodeJpg(img.Image(width: 40, height: 40), quality: 80),
);

ProductWithStock _makeProduct(int id, String name, List<String> paths) {
  const now = '2026-12-12T15:00:00';
  return ProductWithStock(
    product: ProductRow(
      id: id,
      uuid: 'uuid-$id',
      purchaseId: 1,
      categoryId: 1,
      name: name,
      gender: 'MUJER',
      size: 'M',
      color: 'Rosa',
      brand: 'Brisa',
      initialQty: 10,
      costPriceCents: 600,
      salePriceCents: 1850,
      imagePath: ProductImagesCodec.encode(paths),
      isPublicCatalog: true,
      isDeleted: false,
      createdAt: now,
      updatedAt: now,
    ),
    purchaseName: 'STOCK 1 - BLUSAS [12-12-2026]',
    purchaseStatus: 'HABILITADA',
    purchaseAllowsPartialPayments: false,
    categoryName: 'Blusas',
    reservedQty: 0,
    soldQty: 0,
    adjustedOutQty: 0,
    activeSalesCount: 0,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'CatalogPdfService embebe TODAS las fotos en formato grande (1, 3 y 6 fotos)',
    () async {
      final media = _InMemoryMedia();
      final p1 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p1.png',
      );
      final p2 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p2.png',
      );
      final p3 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p3.png',
      );
      final p4 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p4.png',
      );
      final p5 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p5.png',
      );
      final p6 = await media.saveBytes(
        bytes: _tinyPng,
        folder: MediaFolder.products,
        fileName: 'p6.png',
      );

      final pdfBytes = await CatalogPdfService.buildCatalogPdf(
        config: null,
        media: media,
        items: [
          _makeProduct(1, 'Blusa 1 Foto', [p1]),
          _makeProduct(2, 'Vestido 3 Fotos', [p1, p2, p3]),
          _makeProduct(3, 'Set 6 Fotos', [p1, p2, p3, p4, p5, p6]),
        ],
      );

      expect(pdfBytes.length, greaterThan(5000));
      final ascii = latin1.decode(pdfBytes, allowInvalid: true);
      final imageMarkers = RegExp(r'/Subtype\s*/Image').allMatches(ascii).length;
      expect(imageMarkers, equals(10));
    },
  );
}
