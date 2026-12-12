import 'dart:typed_data';

import 'media_storage_service.dart';

MediaStorageService createMediaStorageService() => _WebMediaStorageService();

/// Implementación en memoria para Flutter Web / QA visual con Playwright.
class _WebMediaStorageService implements MediaStorageService {
  final Map<String, Uint8List> _store = {};

  @override
  Future<void> ensureDirectories() async {}

  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async {
    final compressed = MediaStorageService.compressImageBytes(rawBytes);
    final fileName = MediaStorageService.generateJpgFileName(customFileName);
    return saveBytes(bytes: compressed, folder: folder, fileName: fileName);
  }

  @override
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  }) async {
    final relativePath = '${folder.relativeDir}/$fileName';
    _store[relativePath] = bytes;
    return relativePath;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async {
    return _store[relativePath];
  }

  @override
  Future<void> deleteFile(String relativePath) async {
    _store.remove(relativePath);
  }

  @override
  Future<List<String>> listFiles(MediaFolder folder) async {
    final prefix = '${folder.relativeDir}/';
    final matches = _store.keys.where((k) => k.startsWith(prefix)).toList()
      ..sort();
    return matches;
  }
}
