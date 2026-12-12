import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'media_storage_service.dart';

MediaStorageService createMediaStorageService() => _IoMediaStorageService();

class _IoMediaStorageService implements MediaStorageService {
  Future<Directory> _baseDir() async {
    return getApplicationDocumentsDirectory();
  }

  @override
  Future<void> ensureDirectories() async {
    final base = await _baseDir();
    for (final folder in MediaFolder.values) {
      final dir = Directory(p.join(base.path, folder.relativeDir));
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
    }
  }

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
    await ensureDirectories();
    final base = await _baseDir();
    final relativePath = p.posix.join(folder.relativeDir, fileName);
    final file = File(p.join(base.path, folder.relativeDir, fileName));
    await file.writeAsBytes(bytes, flush: true);
    return relativePath;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async {
    final base = await _baseDir();
    final file = File(p.join(base.path, relativePath));
    if (!await file.exists()) return null;
    return file.readAsBytes();
  }

  @override
  Future<void> deleteFile(String relativePath) async {
    final base = await _baseDir();
    final file = File(p.join(base.path, relativePath));
    if (await file.exists()) {
      await file.delete();
    }
  }

  @override
  Future<List<String>> listFiles(MediaFolder folder) async {
    final base = await _baseDir();
    final dir = Directory(p.join(base.path, folder.relativeDir));
    if (!await dir.exists()) return const [];
    final entities = await dir.list().toList();
    final files = entities.whereType<File>().toList()
      ..sort((a, b) => a.statSync().modified.compareTo(b.statSync().modified));
    return files
        .map((f) => p.posix.join(folder.relativeDir, p.basename(f.path)))
        .toList();
  }
}
