import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

/// Carga las fuentes Unicode offline (`NotoSans-Regular` y `NotoSans-Bold`)
/// empaquetadas en `assets/fonts/` para que los PDFs soporten tildes, `ñ`, `¡`, `¿`
/// y símbolos en español sin conexión a internet.
abstract final class PdfFontLoader {
  static pw.ThemeData? _cachedTheme;

  static Future<pw.ThemeData?> loadSpanishTheme() async {
    if (_cachedTheme != null) return _cachedTheme;
    try {
      final regularData = await rootBundle.load(
        'assets/fonts/NotoSans-Regular.ttf',
      );
      final boldData = await rootBundle.load(
        'assets/fonts/NotoSans-Bold.ttf',
      );
      final regular = pw.Font.ttf(regularData);
      final bold = pw.Font.ttf(boldData);
      _cachedTheme = pw.ThemeData.withFont(
        base: regular,
        bold: bold,
      );
      return _cachedTheme;
    } catch (_) {
      // Fallback seguro en entornos de test puro sin asset bundle inicializado.
      return null;
    }
  }
}
