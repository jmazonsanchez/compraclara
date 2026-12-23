import '../../core/constants/app_constants.dart';
import '../../data/database/app_database.dart';

enum CollectionUrgency { overdue, today, upcoming }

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
      .where((i) => i.status == InstallmentStatus.pendiente)
      .firstOrNull;

  /// Verdadero si la venta está activa y tiene saldo pendiente por cobrar
  /// (incluye tanto diferidos/abonos como ventas de pago único en estado PENDIENTE).
  bool get hasPendingCollection =>
      sale.status != SaleStatus.cancelada &&
      sale.balanceDueCents > 0 &&
      (sale.status == SaleStatus.pendiente ||
          sale.status == SaleStatus.enAbonos);

  bool get isSinglePaymentPending =>
      !sale.isInstallment &&
      sale.status == SaleStatus.pendiente &&
      sale.balanceDueCents > 0;

  /// Fecha de cobro efectiva (ISO):
  /// 1. Fecha de la próxima cuota pendiente (diferidos),
  /// 2. `nextPaymentDate` de la venta (abonos sin cronograma),
  /// 3. `saleDate` para ventas de pago único pendientes.
  String get effectiveCollectionDateIso {
    final pendingInst = nextPendingInstallment;
    if (pendingInst != null) return pendingInst.dueDate;
    if (sale.nextPaymentDate != null && sale.nextPaymentDate!.isNotEmpty) {
      return sale.nextPaymentDate!;
    }
    return sale.saleDate;
  }

  /// Fecha de cobro normalizada al inicio del día local (para ordenar y comparar).
  DateTime get effectiveCollectionDateLocal {
    final parsed = DateTime.tryParse(effectiveCollectionDateIso)?.toLocal() ??
        DateTime.now();
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  /// Monto esperado en el próximo cobro (cuota más cercana o saldo pendiente total).
  int get nextCollectionAmountCents {
    final pendingInst = nextPendingInstallment;
    if (pendingInst != null) {
      return (pendingInst.amountCents - pendingInst.paidCents)
          .clamp(0, pendingInst.amountCents);
    }
    return sale.balanceDueCents;
  }

  CollectionUrgency collectionUrgencyAt([DateTime? referenceNow]) {
    final now = referenceNow ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = effectiveCollectionDateLocal;
    if (due.isBefore(today)) return CollectionUrgency.overdue;
    if (due.isAtSameMomentAs(today)) return CollectionUrgency.today;
    return CollectionUrgency.upcoming;
  }

  int daysUntilCollectionAt([DateTime? referenceNow]) {
    final now = referenceNow ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return effectiveCollectionDateLocal.difference(today).inDays;
  }

  /// Ordena cobros pendientes por fecha de cobro más cercana primero
  /// (vencidos -> hoy -> próximos; desempate por mayor saldo pendiente).
  static int compareByClosestCollectionDate(
    SaleWithDetails a,
    SaleWithDetails b,
  ) {
    final cmpDate = a.effectiveCollectionDateLocal.compareTo(
      b.effectiveCollectionDateLocal,
    );
    if (cmpDate != 0) return cmpDate;
    final cmpBalance = b.sale.balanceDueCents.compareTo(a.sale.balanceDueCents);
    if (cmpBalance != 0) return cmpBalance;
    return a.sale.id.compareTo(b.sale.id);
  }

  bool get isDueOrOverdue {
    if (!hasPendingCollection) return false;
    return collectionUrgencyAt() != CollectionUrgency.upcoming;
  }
}
