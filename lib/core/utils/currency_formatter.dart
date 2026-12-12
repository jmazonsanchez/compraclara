import 'package:intl/intl.dart';

/// Formateador central de moneda USD ($) a partir de montos enteros en centavos.
/// Soporta enmascaramiento para el Modo Privacidad (👁️).
abstract final class CurrencyFormatter {
  static const String hiddenPlaceholder = '••••';

  static final NumberFormat _usdNumber = NumberFormat('#,##0.00', 'en_US');

  /// Formatea centavos a USD (`1250` -> `$12.50`, `-500` -> `-$5.00`).
  static String formatCents(
    int cents, {
    bool hideAmount = false,
    bool showPlusSign = false,
  }) {
    if (hideAmount) return '\$$hiddenPlaceholder';
    final isNegative = cents < 0;
    final absValue = cents.abs() / 100.0;
    final formatted = _usdNumber.format(absValue);
    if (isNegative) return '-\$$formatted';
    if (showPlusSign && cents > 0) return '+\$$formatted';
    return '\$$formatted';
  }

  /// Convierte un texto ingresado por el usuario (`12.50` o `12,50`) a centavos.
  static int? parseToCents(String input) {
    final cleaned = input.trim().replaceAll(r'$', '').replaceAll(' ', '');
    if (cleaned.isEmpty) return null;
    final normalized = cleaned.replaceAll(',', '.');
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) return null;
    return (parsed * 100).round();
  }

  /// Convierte un double de monto en dólares a centavos exactos.
  static int dollarsToCents(double dollars) => (dollars * 100).round();
}
