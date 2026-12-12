import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:uuid/uuid.dart';

import '../constants/app_constants.dart';
import 'media_storage_stub.dart'
    if (dart.library.io) 'media_storage_io.dart'
    if (dart.library.js_interop) 'media_storage_web.dart' as impl;

/// Carpetas relativas portables dentro del directorio interno de CompraClara.
enum MediaFolder {
  logo('media/logo'),
  products('media/products'),
  receipts('media/receipts'),
  exports('media/exports'),
  autoBackups('backups/auto');

  const MediaFolder(this.relativeDir);
  final String relativeDir;
}

/// Servicio local de archivos multimedia con compresión automática de imágenes
/// y rutas relativas portables para backups `.zip`.
abstract class MediaStorageService {
  static const _uuid = Uuid();

  factory MediaStorageService() => impl.createMediaStorageService();

  /// Inicializa la estructura de carpetas locales (`media/*` y `backups/auto`).
  Future<void> ensureDirectories();

  /// Comprime y guarda una imagen en la carpeta indicada, devolviendo su ruta
  /// relativa portable (ej. `media/products/<uuid>.jpg`).
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  });

  /// Guarda bytes arbitrarios (ej. PDF, CSV, ZIP) y devuelve la ruta relativa.
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  });

  /// Lee los bytes de un archivo a partir de su ruta relativa.
  Future<Uint8List?> readBytes(String relativePath);

  /// Elimina un archivo por ruta relativa si existe.
  Future<void> deleteFile(String relativePath);

  /// Lista las rutas relativas de los archivos existentes en [folder],
  /// ordenadas alfabéticamente (más antiguos primero cuando tienen timestamp).
  Future<List<String>> listFiles(MediaFolder folder);

  /// Comprime y redimensiona una imagen a máximo `maxDimensionPx` (1280px)
  /// en formato JPEG calidad 80 (~150-250 KB legibles).
  static Uint8List compressImageBytes(
    Uint8List rawBytes, {
    int maxDimensionPx = AppConstants.maxImageDimensionPx,
    int quality = AppConstants.jpegQuality,
  }) {
    final decoded = img.decodeImage(rawBytes);
    if (decoded == null) return rawBytes;

    img.Image processed = decoded;
    if (decoded.width > maxDimensionPx || decoded.height > maxDimensionPx) {
      if (decoded.width >= decoded.height) {
        processed = img.copyResize(decoded, width: maxDimensionPx);
      } else {
        processed = img.copyResize(decoded, height: maxDimensionPx);
      }
    }

    return Uint8List.fromList(img.encodeJpg(processed, quality: quality));
  }

  static String generateJpgFileName([String? customName]) {
    if (customName != null && customName.trim().isNotEmpty) {
      final clean = customName.trim();
      return clean.endsWith('.jpg') ? clean : '$clean.jpg';
    }
    return '${_uuid.v4()}.jpg';
  }
}
