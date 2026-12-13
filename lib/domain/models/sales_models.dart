import '../../data/database/app_database.dart';

class CartLineInput {
  const CartLineInput({
    required this.productId,
    required this.purchaseId,
    required this.productName,
    required this.purchaseName,
    required this.purchaseAllowsPartialPayments,
    required this.unitCostCents,
    required this.originalUnitPriceCents,
    required this.finalUnitPriceCents,
    required this.quantity,
    required this.maxAvailableQty,
    this.itemDiscountCents = 0,
  });

  final int productId;
  final int purchaseId;
  final String productName;
  final String purchaseName;
  final bool purchaseAllowsPartialPayments;
  final int unitCostCents;
  final int originalUnitPriceCents;
  final int finalUnitPriceCents;
  final int quantity;
  final int maxAvailableQty;
  final int itemDiscountCents;

  int get grossLineCents => finalUnitPriceCents * quantity;
  int get afterItemDiscountCents =>
      (grossLineCents - itemDiscountCents).clamp(0, grossLineCents);
  int get totalCostCents => unitCostCents * quantity;

  /// Verdadero cuando el precio negociado o descuento deja el ítem bajo su costo.
  bool get isBelowCost => afterItemDiscountCents < totalCostCents;

  /// Pérdida estimada en centavos (positiva cuando `isBelowCost == true`).
  int get estimatedLossCents =>
      isBelowCost ? (totalCostCents - afterItemDiscountCents) : 0;

  CartLineInput copyWith({
    int? finalUnitPriceCents,
    int? quantity,
    int? itemDiscountCents,
  }) {
    return CartLineInput(
      productId: productId,
      purchaseId: purchaseId,
      productName: productName,
      purchaseName: purchaseName,
      purchaseAllowsPartialPayments: purchaseAllowsPartialPayments,
      unitCostCents: unitCostCents,
      originalUnitPriceCents: originalUnitPriceCents,
      finalUnitPriceCents: finalUnitPriceCents ?? this.finalUnitPriceCents,
      quantity: quantity ?? this.quantity,
      maxAvailableQty: maxAvailableQty,
      itemDiscountCents: itemDiscountCents ?? this.itemDiscountCents,
    );
  }
}

class SaleItemDetail {
  const SaleItemDetail({
    required this.item,
    required this.productName,
    required this.purchaseName,
  });

  final SaleItemRow item;
  final String productName;
  final String purchaseName;
}

class InstallmentPlanInput {
  const InstallmentPlanInput({
    required this.dueDate,
    required this.amountCents,
  });

  final DateTime dueDate;
  final int amountCents;
}

class SaleWithDetails {
  const SaleWithDetails({
    required this.sale,
    required this.customer,
    required this.items,
    required this.payments,
    this.installments = const [],
  });

  final SaleRow sale;
  final CustomerRow customer;
  final List<SaleItemDetail> items;
  final List<SalePaymentRow> payments;
  final List<SaleInstallmentRow> installments;

  SaleInstallmentRow? get nextPendingInstallment => installments
      .where((i) => i.status == 'PENDIENTE')
      .firstOrNull;

  bool get isDueOrOverdue {
    if (sale.nextPaymentDate == null) return false;
    if (sale.status != 'EN_ABONOS' && sale.status != 'PENDIENTE') return false;
    if (!sale.isInstallment) return false;
    final due = DateTime.tryParse(sale.nextPaymentDate!)?.toLocal();
    if (due == null) return false;
    final now = DateTime.now();
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return !due.isAfter(todayEnd);
  }
}
