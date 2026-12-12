/// Utilidades matemáticas exactas en centavos para descuentos, prorrateos
/// multi-compra y ganancias sin errores de punto flotante.
abstract final class MoneyMath {
  /// Calcula el descuento en centavos para un monto base dado un porcentaje
  /// (ej. 10.0 = 10%).
  static int percentDiscountCents(int baseCents, double percent) {
    if (baseCents <= 0 || percent <= 0) return 0;
    final clamped = percent.clamp(0.0, 100.0);
    return ((baseCents * clamped) / 100.0).round();
  }

  /// Prorratea un descuento global (`orderDiscountCents`) entre las líneas de
  /// una venta proporcionalmente al subtotal neto previo de cada línea.
  /// Garantiza que la suma de los prorrateos sea EXACTAMENTE `orderDiscountCents`
  /// (sin perder ni un centavo por redondeo).
  static List<int> prorateDiscountCents({
    required List<int> lineBaseSubtotalsCents,
    required int orderDiscountCents,
  }) {
    if (lineBaseSubtotalsCents.isEmpty) return const [];
    final totalBase = lineBaseSubtotalsCents.fold<int>(0, (a, b) => a + b);
    if (totalBase <= 0 || orderDiscountCents <= 0) {
      return List<int>.filled(lineBaseSubtotalsCents.length, 0);
    }

    final effectiveDiscount = orderDiscountCents > totalBase
        ? totalBase
        : orderDiscountCents;

    final rawShares = lineBaseSubtotalsCents
        .map((sub) => (sub * effectiveDiscount) / totalBase)
        .toList();
    final floored = rawShares.map((v) => v.floor()).toList();
    var remainder = effectiveDiscount - floored.fold<int>(0, (a, b) => a + b);

    // Distribuye los centavos sobrantes a las líneas con mayor fracción decimal.
    final indicesByFraction = List<int>.generate(rawShares.length, (i) => i)
      ..sort((a, b) {
        final fracA = rawShares[a] - floored[a];
        final fracB = rawShares[b] - floored[b];
        return fracB.compareTo(fracA);
      });

    for (var i = 0; i < indicesByFraction.length && remainder > 0; i++) {
      final idx = indicesByFraction[i];
      if (floored[idx] < lineBaseSubtotalsCents[idx]) {
        floored[idx] += 1;
        remainder -= 1;
      }
    }
    return floored;
  }

  /// Calcula ganancia de línea en centavos: `netLineTotal - (unitCost * qty)`.
  static int lineProfitCents({
    required int netLineTotalCents,
    required int unitCostCents,
    required int quantity,
  }) {
    return netLineTotalCents - (unitCostCents * quantity);
  }
}
