import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'media_storage_service.dart';

MediaStorageService createMediaStorageService() => _WebMediaStorageService();

/// Implementación persistente en navegador vía **IndexedDB** (`compraclara_media_v1`)
/// con caché en memoria, para que el logo, fotos de productos y comprobantes
/// sobrevivan recargas (`F5`) y cierres del navegador en Flutter Web.
class _WebMediaStorageService implements MediaStorageService {
  static const String _dbName = 'compraclara_media_v1';
  static const String _storeName = 'files';

  final Map<String, Uint8List> _cache = {};
  web.IDBDatabase? _idb;
  Future<web.IDBDatabase?>? _openFuture;

  Future<web.IDBDatabase?> _database() {
    if (_idb != null) return Future.value(_idb);
    return _openFuture ??= _openDb();
  }

  Future<web.IDBDatabase?> _openDb() async {
    try {
      final completer = Completer<web.IDBDatabase?>();
      final req = web.window.indexedDB.open(_dbName, 1);

      req.onupgradeneeded = ((web.Event _) {
        final db = req.result as web.IDBDatabase;
        if (!db.objectStoreNames.contains(_storeName)) {
          db.createObjectStore(_storeName);
        }
      }).toJS;

      req.onsuccess = ((web.Event _) {
        final db = req.result as web.IDBDatabase;
        _idb = db;
        if (!completer.isCompleted) completer.complete(db);
      }).toJS;

      req.onerror = ((web.Event _) {
        if (!completer.isCompleted) completer.complete(null);
      }).toJS;

      return await completer.future;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> ensureDirectories() async {
    await _database();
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
    final relativePath = '${folder.relativeDir}/$fileName';
    _cache[relativePath] = bytes;

    final db = await _database();
    if (db != null) {
      try {
        final completer = Completer<void>();
        final tx = db.transaction(_storeName.toJS, 'readwrite');
        final store = tx.objectStore(_storeName);
        store.put(base64Encode(bytes).toJS, relativePath.toJS);
        tx.oncomplete = ((web.Event _) {
          if (!completer.isCompleted) completer.complete();
        }).toJS;
        tx.onerror = ((web.Event _) {
          if (!completer.isCompleted) completer.complete();
        }).toJS;
        await completer.future;
      } catch (_) {
        // Fallback silencioso a caché en memoria si IndexedDB está restringido.
      }
    }
    return relativePath;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async {
    final cached = _cache[relativePath];
    if (cached != null) return cached;

    final db = await _database();
    if (db == null) return null;

    try {
      final completer = Completer<Uint8List?>();
      final tx = db.transaction(_storeName.toJS, 'readonly');
      final store = tx.objectStore(_storeName);
      final req = store.get(relativePath.toJS);
      req.onsuccess = ((web.Event _) {
        final result = req.result;
        if (result != null && result.isA<JSString>()) {
          final decoded = base64Decode((result as JSString).toDart);
          _cache[relativePath] = decoded;
          if (!completer.isCompleted) completer.complete(decoded);
        } else {
          if (!completer.isCompleted) completer.complete(null);
        }
      }).toJS;
      req.onerror = ((web.Event _) {
        if (!completer.isCompleted) completer.complete(null);
      }).toJS;
      return await completer.future;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> deleteFile(String relativePath) async {
    _cache.remove(relativePath);
    final db = await _database();
    if (db == null) return;
    try {
      final completer = Completer<void>();
      final tx = db.transaction(_storeName.toJS, 'readwrite');
      tx.objectStore(_storeName).delete(relativePath.toJS);
      tx.oncomplete = ((web.Event _) {
        if (!completer.isCompleted) completer.complete();
      }).toJS;
      tx.onerror = ((web.Event _) {
        if (!completer.isCompleted) completer.complete();
      }).toJS;
      await completer.future;
    } catch (_) {}
  }

  @override
  Future<List<String>> listFiles(MediaFolder folder) async {
    final prefix = '${folder.relativeDir}/';
    final keys = <String>{
      ..._cache.keys.where((k) => k.startsWith(prefix)),
    };

    final db = await _database();
    if (db != null) {
      try {
        final completer = Completer<void>();
        final tx = db.transaction(_storeName.toJS, 'readonly');
        final req = tx.objectStore(_storeName).getAllKeys();
        req.onsuccess = ((web.Event _) {
          final res = req.result;
          if (res != null && res.isA<JSArray>()) {
            final arr = (res as JSArray).toDart;
            for (final item in arr) {
              if (item != null && item.isA<JSString>()) {
                final k = (item as JSString).toDart;
                if (k.startsWith(prefix)) keys.add(k);
              }
            }
          }
          if (!completer.isCompleted) completer.complete();
        }).toJS;
        req.onerror = ((web.Event _) {
          if (!completer.isCompleted) completer.complete();
        }).toJS;
        await completer.future;
      } catch (_) {}
    }

    final sorted = keys.toList()..sort();
    return sorted;
  }
}
