import 'package:flutter/foundation.dart';

/// Bandera de compilación para activar data de prueba únicamente en QA/Dev.
/// En builds de instalación móvil (`flutter build apk --release`) es SIEMPRE false
/// y el compilador elimina el código demo mediante tree-shaking.
abstract final class AppEnv {
  static const bool _rawSeedDemoData = bool.fromEnvironment(
    'SEED_DEMO_DATA',
    defaultValue: false,
  );

  /// Nunca permite activar data demo en builds release.
  static bool get seedDemoData => !kReleaseMode && _rawSeedDemoData;
}
