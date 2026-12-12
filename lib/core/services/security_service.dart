import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

/// Abstracción de almacenamiento cifrado (inyectable para pruebas unitarias).
abstract class SecureKeyStore {
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> delete(String key);
}

class FlutterSecureKeyStore implements SecureKeyStore {
  FlutterSecureKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class MemorySecureKeyStore implements SecureKeyStore {
  final Map<String, String> _map = {};

  @override
  Future<void> write(String key, String value) async => _map[key] = value;

  @override
  Future<String?> read(String key) async => _map[key];

  @override
  Future<void> delete(String key) async => _map.remove(key);
}

/// Servicio local de seguridad:
/// - PIN (4 a 6 dígitos) almacenado con hash SHA-256 + salt aleatorio.
/// - Recuperación local por pregunta secreta y código de recuperación de 8 dígitos.
/// - Biometría del dispositivo vía `local_auth`.
class SecurityService {
  SecurityService({
    SecureKeyStore? store,
    LocalAuthentication? localAuth,
  })  : _store = store ?? FlutterSecureKeyStore(),
        _localAuth = localAuth ?? LocalAuthentication();

  static const _kPinSalt = 'cc_pin_salt';
  static const _kPinHash = 'cc_pin_hash';
  static const _kRecoveryAnswerHash = 'cc_recovery_answer_hash';
  static const _kRecoveryCodeHash = 'cc_recovery_code_hash';

  final SecureKeyStore _store;
  final LocalAuthentication _localAuth;
  final Random _random = Random.secure();

  String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _generateRecoveryCode() {
    final p1 = List<int>.generate(4, (_) => _random.nextInt(10)).join();
    final p2 = List<int>.generate(4, (_) => _random.nextInt(10)).join();
    return '$p1-$p2';
  }

  String _hashValue(String salt, String raw) {
    final digest = sha256.convert(utf8.encode('$salt::$raw'));
    return digest.toString();
  }

  String _normalizeRecovery(String input) {
    return input.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  String _normalizeCode(String input) {
    return input.replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Valida que el PIN tenga 4 a 6 dígitos numéricos.
  static bool isValidPinFormat(String pin) {
    return RegExp(r'^\d{4,6}$').hasMatch(pin);
  }

  /// Configura el PIN, la respuesta secreta de recuperación y genera un código
  /// de recuperación de 8 dígitos (`XXXX-XXXX`) que se muestra una única vez.
  Future<String> setupPin({
    required String pin,
    required String recoveryAnswer,
  }) async {
    if (!isValidPinFormat(pin)) {
      throw ArgumentError('El PIN debe contener entre 4 y 6 dígitos.');
    }
    final normalizedAnswer = _normalizeRecovery(recoveryAnswer);
    if (normalizedAnswer.length < 2) {
      throw ArgumentError('La respuesta secreta es demasiado corta.');
    }

    final salt = _generateSalt();
    final recoveryCode = _generateRecoveryCode();

    await _store.write(_kPinSalt, salt);
    await _store.write(_kPinHash, _hashValue(salt, pin));
    await _store.write(
      _kRecoveryAnswerHash,
      _hashValue(salt, normalizedAnswer),
    );
    await _store.write(
      _kRecoveryCodeHash,
      _hashValue(salt, _normalizeCode(recoveryCode)),
    );

    return recoveryCode;
  }

  Future<bool> hasPinConfigured() async {
    final hash = await _store.read(_kPinHash);
    return hash != null && hash.isNotEmpty;
  }

  Future<bool> verifyPin(String pin) async {
    final salt = await _store.read(_kPinSalt);
    final stored = await _store.read(_kPinHash);
    if (salt == null || stored == null) return false;
    return _hashValue(salt, pin) == stored;
  }

  Future<bool> verifyRecoveryAnswer(String answer) async {
    final salt = await _store.read(_kPinSalt);
    final stored = await _store.read(_kRecoveryAnswerHash);
    if (salt == null || stored == null) return false;
    return _hashValue(salt, _normalizeRecovery(answer)) == stored;
  }

  Future<bool> verifyRecoveryCode(String code) async {
    final salt = await _store.read(_kPinSalt);
    final stored = await _store.read(_kRecoveryCodeHash);
    if (salt == null || stored == null) return false;
    return _hashValue(salt, _normalizeCode(code)) == stored;
  }

  /// Actualiza el PIN manteniendo la recuperación (o generando un nuevo código).
  Future<void> updatePinOnly(String newPin) async {
    if (!isValidPinFormat(newPin)) {
      throw ArgumentError('El PIN debe contener entre 4 y 6 dígitos.');
    }
    final salt = await _store.read(_kPinSalt);
    if (salt == null) {
      throw StateError('No existe una configuración previa de PIN.');
    }
    await _store.write(_kPinHash, _hashValue(salt, newPin));
  }

  Future<void> clearSecurity() async {
    await _store.delete(_kPinSalt);
    await _store.delete(_kPinHash);
    await _store.delete(_kRecoveryAnswerHash);
    await _store.delete(_kRecoveryCodeHash);
  }

  Future<bool> canUseBiometrics() async {
    if (kIsWeb) return false;
    try {
      final supported = await _localAuth.isDeviceSupported();
      final canCheck = await _localAuth.canCheckBiometrics;
      return supported && canCheck;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticateWithBiometrics() async {
    if (kIsWeb) return false;
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Confirma tu identidad para ingresar a Compra Clara',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
    } catch (_) {
      return false;
    }
  }
}
