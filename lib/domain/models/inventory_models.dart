import '../../data/database/app_database.dart';

/// Excepción de dominio cuando se intenta eliminar un producto que tiene ventas activas.
class ProductHasSalesException implements Exception {
  const ProductHasSalesException({
    required this.productName,
    required this.saleCodes,
    required this.saleIds,
  });

  final String productName;
  final List<String> saleCodes;
  final List<int> saleIds;

  @override
  String toString() =>
      'No puedes eliminar "$productName" porque tiene ${saleCodes.length} '
      'venta(s) asociada(s) (${saleCodes.join(', ')}). '
      'Anula primero esas ventas y luego elimina el producto.';
}

class ProductWithStock {
  const ProductWithStock({
    required this.product,
    required this.purchaseName,
    required this.purchaseStatus,
    required this.purchaseAllowsPartialPayments,
    required this.categoryName,
    required this.soldQty,
    required this.reservedQty,
    required this.adjustedOutQty,
    required this.activeSalesCount,
  });

  final ProductRow product;
  final String purchaseName;
  final String purchaseStatus;
  final bool purchaseAllowsPartialPayments;
  final String categoryName;
  final int soldQty;
  final int reservedQty;
  final int adjustedOutQty;
  final int activeSalesCount;

  int get committedQty => soldQty + reservedQty + adjustedOutQty;
  int get availableQty =>
      (product.initialQty - committedQty).clamp(0, product.initialQty);
  int get investmentCents => product.initialQty * product.costPriceCents;
}

class PurchaseSummary {
  const PurchaseSummary({
    required this.purchase,
    required this.categoryName,
    required this.activeProductsCount,
    required this.totalUnits,
    required this.soldUnits,
    required this.reservedUnits,
    required this.adjustedOutUnits,
    required this.availableUnits,
    required this.merchandiseInvestmentCents,
    required this.additionalExpensesCents,
    required this.effectiveRevenueCents,
    required this.effectiveGrossProfitCents,
    this.reservedProductsNetCents = 0,
    required this.paidInstallmentsCents,
    required this.pendingProductsAmountCents,
    required this.shippingTotalCents,
    required this.adjustmentsCostCents,
    required this.remainingStockCostCents,
    required this.remainingStockSaleValueCents,
    required this.cashCollectedCents,
    required this.transferCollectedCents,
    required this.cashCount,
    required this.transferCount,
    required this.genderBreakdown,
  });

  final PurchaseRow purchase;
  final String categoryName;
  final int activeProductsCount;
  final int totalUnits;
  final int soldUnits;
  final int reservedUnits;
  final int adjustedOutUnits;
  final int availableUnits;
  final int merchandiseInvestmentCents;
  final int additionalExpensesCents;
  final int effectiveRevenueCents;
  final int effectiveGrossProfitCents;
  final int reservedProductsNetCents;
  final int paidInstallmentsCents;
  final int pendingProductsAmountCents;
  final int shippingTotalCents;
  final int adjustmentsCostCents;
  final int remainingStockCostCents;
  final int remainingStockSaleValueCents;
  final int cashCollectedCents;
  final int transferCollectedCents;
  final int cashCount;
  final int transferCount;
  final Map<String, int> genderBreakdown;

  int get totalInvestmentCents =>
      merchandiseInvestmentCents + additionalExpensesCents;

  /// Ganancia neta real considerando la cobertura de los gastos adicionales de la compra.
  int get netRealProfitCents =>
      effectiveGrossProfitCents - additionalExpensesCents;

  double get soldProgress =>
      totalUnits <= 0 ? 0.0 : (soldUnits / totalUnits).clamp(0.0, 1.0);

  double get investmentRecoveryProgress => totalInvestmentCents <= 0
      ? 0.0
      : (effectiveRevenueCents / totalInvestmentCents).clamp(0.0, 1.0);

  /// Monto faltante para cubrir el 100% de la inversión (0 si ya se superó).
  int get missingToBreakEvenCents {
    final diff = totalInvestmentCents - effectiveRevenueCents;
    return diff > 0 ? diff : 0;
  }

  /// Utilidad libre real sobre la inversión una vez superado el punto de equilibrio.
  int get freeProfitOverInvestmentCents {
    final diff = effectiveRevenueCents - totalInvestmentCents;
    return diff > 0 ? diff : 0;
  }

  double get grossMarginPercent => effectiveRevenueCents <= 0
      ? 0.0
      : (effectiveGrossProfitCents / effectiveRevenueCents) * 100.0;

  /// Ingreso total aproximado al vender el 100% del stock (ventas efectivas +
  /// reservas vigentes + stock disponible a su precio de venta actual).
  int get projectedTotalRevenueCents =>
      effectiveRevenueCents +
      reservedProductsNetCents +
      remainingStockSaleValueCents;

  /// Ganancia neta total aproximada al vender todo el stock (descontando toda
  /// la inversión de mercadería y gastos adicionales).
  int get projectedTotalProfitCents =>
      projectedTotalRevenueCents - totalInvestmentCents;

  /// Rentabilidad total proyectada (ROI %) sobre la inversión al vender todo el stock.
  double get projectedRoiPercent => totalInvestmentCents <= 0
      ? 0.0
      : (projectedTotalProfitCents / totalInvestmentCents) * 100.0;

  /// Rentabilidad neta real actual (ROI %) sobre la inversión total.
  double get currentRoiPercent => totalInvestmentCents <= 0
      ? 0.0
      : (netRealProfitCents / totalInvestmentCents) * 100.0;

  /// Porcentaje de ganancia ya logrado respecto a la ganancia total aproximada
  /// al vender todo el stock (0% mientras la ganancia neta sea <= 0).
  double get earnedProfitPercent {
    if (projectedTotalProfitCents <= 0 || netRealProfitCents <= 0) return 0.0;
    return (netRealProfitCents / projectedTotalProfitCents) * 100.0;
  }

  /// Avance normalizado (0.0 a 1.0) para barra visual de porcentaje ganado.
  double get earnedProfitProgress => (earnedProfitPercent / 100.0).clamp(0.0, 1.0);
}
