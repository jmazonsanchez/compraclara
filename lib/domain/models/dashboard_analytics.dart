import '../../core/constants/app_constants.dart';
import 'inventory_models.dart';
import 'sales_models.dart';

enum DashboardRange {
  days7('7d', 'Últimos 7 días'),
  days30('30d', 'Últimos 30 días'),
  months3('3m', 'Últimos 3 meses'),
  months6('6m', 'Últimos 6 meses');

  const DashboardRange(this.shortLabel, this.longLabel);

  final String shortLabel;
  final String longLabel;
}

class DashboardOverview {
  const DashboardOverview({
    required this.stocksCount,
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
    required this.reservedProductsNetCents,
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

  final int stocksCount;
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

  int get netRealProfitCents =>
      effectiveGrossProfitCents - additionalExpensesCents;

  double get soldProgress =>
      totalUnits <= 0 ? 0.0 : (soldUnits / totalUnits).clamp(0.0, 1.0);

  double get investmentRecoveryProgress => totalInvestmentCents <= 0
      ? 0.0
      : (effectiveRevenueCents / totalInvestmentCents).clamp(0.0, 1.0);

  int get missingToBreakEvenCents {
    final diff = totalInvestmentCents - effectiveRevenueCents;
    return diff > 0 ? diff : 0;
  }

  int get freeProfitOverInvestmentCents {
    final diff = effectiveRevenueCents - totalInvestmentCents;
    return diff > 0 ? diff : 0;
  }

  double get grossMarginPercent => effectiveRevenueCents <= 0
      ? 0.0
      : (effectiveGrossProfitCents / effectiveRevenueCents) * 100.0;

  int get projectedTotalRevenueCents =>
      effectiveRevenueCents +
      reservedProductsNetCents +
      remainingStockSaleValueCents;

  int get projectedTotalProfitCents =>
      projectedTotalRevenueCents - totalInvestmentCents;

  double get projectedRoiPercent => totalInvestmentCents <= 0
      ? 0.0
      : (projectedTotalProfitCents / totalInvestmentCents) * 100.0;

  double get earnedProfitPercent {
    if (projectedTotalProfitCents <= 0 || netRealProfitCents <= 0) return 0.0;
    return (netRealProfitCents / projectedTotalProfitCents) * 100.0;
  }

  double get earnedProfitProgress =>
      (earnedProfitPercent / 100.0).clamp(0.0, 1.0);

  factory DashboardOverview.fromSummaries(List<PurchaseSummary> summaries) {
    var activeProducts = 0;
    var totalUnits = 0;
    var soldUnits = 0;
    var reservedUnits = 0;
    var adjustedOutUnits = 0;
    var availableUnits = 0;
    var merchInvest = 0;
    var extraExpenses = 0;
    var effRev = 0;
    var effGross = 0;
    var reservedNet = 0;
    var paidInst = 0;
    var pendingProd = 0;
    var shipping = 0;
    var adjCost = 0;
    var remCost = 0;
    var remSale = 0;
    var cashCents = 0;
    var transferCents = 0;
    var cashCount = 0;
    var transferCount = 0;
    final gender = <String, int>{
      ProductGender.mujer: 0,
      ProductGender.hombre: 0,
      ProductGender.unisex: 0,
    };

    for (final s in summaries) {
      activeProducts += s.activeProductsCount;
      totalUnits += s.totalUnits;
      soldUnits += s.soldUnits;
      reservedUnits += s.reservedUnits;
      adjustedOutUnits += s.adjustedOutUnits;
      availableUnits += s.availableUnits;
      merchInvest += s.merchandiseInvestmentCents;
      extraExpenses += s.additionalExpensesCents;
      effRev += s.effectiveRevenueCents;
      effGross += s.effectiveGrossProfitCents;
      reservedNet += s.reservedProductsNetCents;
      paidInst += s.paidInstallmentsCents;
      pendingProd += s.pendingProductsAmountCents;
      shipping += s.shippingTotalCents;
      adjCost += s.adjustmentsCostCents;
      remCost += s.remainingStockCostCents;
      remSale += s.remainingStockSaleValueCents;
      cashCents += s.cashCollectedCents;
      transferCents += s.transferCollectedCents;
      cashCount += s.cashCount;
      transferCount += s.transferCount;
      for (final key in gender.keys) {
        gender[key] = (gender[key] ?? 0) + (s.genderBreakdown[key] ?? 0);
      }
    }

    return DashboardOverview(
      stocksCount: summaries.length,
      activeProductsCount: activeProducts,
      totalUnits: totalUnits,
      soldUnits: soldUnits,
      reservedUnits: reservedUnits,
      adjustedOutUnits: adjustedOutUnits,
      availableUnits: availableUnits,
      merchandiseInvestmentCents: merchInvest,
      additionalExpensesCents: extraExpenses,
      effectiveRevenueCents: effRev,
      effectiveGrossProfitCents: effGross,
      reservedProductsNetCents: reservedNet,
      paidInstallmentsCents: paidInst,
      pendingProductsAmountCents: pendingProd,
      shippingTotalCents: shipping,
      adjustmentsCostCents: adjCost,
      remainingStockCostCents: remCost,
      remainingStockSaleValueCents: remSale,
      cashCollectedCents: cashCents,
      transferCollectedCents: transferCents,
      cashCount: cashCount,
      transferCount: transferCount,
      genderBreakdown: gender,
    );
  }
}

class TrendBucket {
  const TrendBucket({
    required this.label,
    required this.salesCents,
    required this.collectedCents,
  });

  final String label;
  final int salesCents;
  final int collectedCents;
}

class CollectionHealthBreakdown {
  const CollectionHealthBreakdown({
    required this.cashCollectedCents,
    required this.transferCollectedCents,
    required this.pendingOnTimeCents,
    required this.overdueCents,
    required this.overdueCount,
    required this.todayCount,
    required this.pendingSalesCount,
  });

  final int cashCollectedCents;
  final int transferCollectedCents;
  final int pendingOnTimeCents;
  final int overdueCents;
  final int overdueCount;
  final int todayCount;
  final int pendingSalesCount;

  int get totalCollectedCents => cashCollectedCents + transferCollectedCents;
  int get totalPendingCents => pendingOnTimeCents + overdueCents;
  int get totalTrackedCents => totalCollectedCents + totalPendingCents;

  double get collectionRatePercent => totalTrackedCents <= 0
      ? 0.0
      : (totalCollectedCents / totalTrackedCents) * 100.0;
}

class DashboardAnalyticsData {
  const DashboardAnalyticsData({
    required this.overview,
    required this.trendBuckets,
    required this.collectionHealth,
    required this.stockComparison,
  });

  final DashboardOverview overview;
  final List<TrendBucket> trendBuckets;
  final CollectionHealthBreakdown collectionHealth;
  final List<PurchaseSummary> stockComparison;

  int get trendTotalSalesCents =>
      trendBuckets.fold<int>(0, (s, b) => s + b.salesCents);

  int get trendTotalCollectedCents =>
      trendBuckets.fold<int>(0, (s, b) => s + b.collectedCents);
}

abstract final class DashboardAnalyticsBuilder {
  static const _monthNames = [
    'Ene',
    'Feb',
    'Mar',
    'Abr',
    'May',
    'Jun',
    'Jul',
    'Ago',
    'Sep',
    'Oct',
    'Nov',
    'Dic',
  ];

  static const _weekdayShort = [
    'Lun',
    'Mar',
    'Mié',
    'Jue',
    'Vie',
    'Sáb',
    'Dom',
  ];

  static DashboardAnalyticsData build({
    required List<PurchaseSummary> includedSummaries,
    required List<SaleWithDetails> allSales,
    required DashboardRange range,
    DateTime? now,
  }) {
    final refNow = now ?? DateTime.now();
    final includedIds = includedSummaries.map((s) => s.purchase.id).toSet();
    final overview = DashboardOverview.fromSummaries(includedSummaries);

    // Filtrar ventas activas (no canceladas) que correspondan a los stocks incluidos
    final relevantSales = allSales.where((sale) {
      if (sale.sale.status == SaleStatus.cancelada) return false;
      if (includedIds.isEmpty) return false;
      return sale.items.any((it) => includedIds.contains(it.item.purchaseId));
    }).toList();

    // Fracción de cada venta correspondiente a los stocks incluidos (soporta ventas multi-stock)
    double shareFor(SaleWithDetails detail) {
      if (detail.items.isEmpty) return 1.0;
      var matched = 0;
      var total = 0;
      for (final it in detail.items) {
        total += it.item.netLineTotalCents;
        if (includedIds.contains(it.item.purchaseId)) {
          matched += it.item.netLineTotalCents;
        }
      }
      if (total <= 0) {
        final matchedItems = detail.items
            .where((it) => includedIds.contains(it.item.purchaseId))
            .length;
        return matchedItems / detail.items.length;
      }
      return (matched / total).clamp(0.0, 1.0);
    }

    // 1. Salud de Cobros y Caja
    var cashCollected = 0;
    var transferCollected = 0;
    var pendingOnTime = 0;
    var overdueCents = 0;
    var overdueCount = 0;
    var todayCount = 0;
    var pendingSalesCount = 0;

    for (final detail in relevantSales) {
      final share = shareFor(detail);
      for (final pay in detail.payments) {
        final scaled = (pay.amountCents * share).round();
        if (pay.paymentMethod == PaymentMethod.efectivo) {
          cashCollected += scaled;
        } else {
          transferCollected += scaled;
        }
      }

      if (detail.hasPendingCollection) {
        pendingSalesCount += 1;
        final scaledPending = (detail.sale.balanceDueCents * share).round();
        final urgency = detail.collectionUrgencyAt(refNow);
        if (urgency == CollectionUrgency.overdue) {
          overdueCents += scaledPending;
          overdueCount += 1;
        } else {
          pendingOnTime += scaledPending;
          if (urgency == CollectionUrgency.today) {
            todayCount += 1;
          }
        }
      }
    }

    final collectionHealth = CollectionHealthBreakdown(
      cashCollectedCents: cashCollected,
      transferCollectedCents: transferCollected,
      pendingOnTimeCents: pendingOnTime,
      overdueCents: overdueCents,
      overdueCount: overdueCount,
      todayCount: todayCount,
      pendingSalesCount: pendingSalesCount,
    );

    // 2. Evolución de Ventas vs. Cobros en el tiempo según rango
    final trendBuckets = _buildTrendBuckets(
      relevantSales: relevantSales,
      shareFor: shareFor,
      range: range,
      now: refNow,
    );

    // 3. Comparativa por stock (hasta 6 stocks más recientes/activos ordenados por secuencia)
    final stockComparison = List<PurchaseSummary>.from(includedSummaries)
      ..sort(
        (a, b) =>
            b.purchase.sequenceNumber.compareTo(a.purchase.sequenceNumber),
      );
    final topStocks = stockComparison.take(6).toList().reversed.toList();

    return DashboardAnalyticsData(
      overview: overview,
      trendBuckets: trendBuckets,
      collectionHealth: collectionHealth,
      stockComparison: topStocks,
    );
  }

  static List<TrendBucket> _buildTrendBuckets({
    required List<SaleWithDetails> relevantSales,
    required double Function(SaleWithDetails) shareFor,
    required DashboardRange range,
    required DateTime now,
  }) {
    final today = DateTime(now.year, now.month, now.day);
    final slots = <_TimeSlot>[];

    switch (range) {
      case DashboardRange.days7:
        for (var i = 6; i >= 0; i--) {
          final start = today.subtract(Duration(days: i));
          final end = start.add(const Duration(days: 1));
          slots.add(
            _TimeSlot(
              label: _weekdayShort[start.weekday - 1],
              start: start,
              endExclusive: end,
            ),
          );
        }
      case DashboardRange.days30:
        // 6 bloques de 5 días para máxima claridad en móvil
        for (var i = 5; i >= 0; i--) {
          final end = today.add(const Duration(days: 1)).subtract(
                Duration(days: i * 5),
              );
          final start = end.subtract(const Duration(days: 5));
          final dd = start.day.toString().padLeft(2, '0');
          final mm = start.month.toString().padLeft(2, '0');
          slots.add(
            _TimeSlot(
              label: '$dd/$mm',
              start: start,
              endExclusive: end,
            ),
          );
        }
      case DashboardRange.months3:
      case DashboardRange.months6:
        final monthCount = range == DashboardRange.months3 ? 3 : 6;
        for (var i = monthCount - 1; i >= 0; i--) {
          final start = DateTime(now.year, now.month - i, 1);
          final end = DateTime(start.year, start.month + 1, 1);
          slots.add(
            _TimeSlot(
              label: _monthNames[start.month - 1],
              start: start,
              endExclusive: end,
            ),
          );
        }
    }

    final salesSums = List<int>.filled(slots.length, 0);
    final collectedSums = List<int>.filled(slots.length, 0);

    for (final detail in relevantSales) {
      final share = shareFor(detail);
      final saleDt = DateTime.tryParse(detail.sale.saleDate)?.toLocal();
      if (saleDt != null) {
        final scaledSale = (detail.sale.productsNetTotalCents * share).round();
        for (var i = 0; i < slots.length; i++) {
          if (!saleDt.isBefore(slots[i].start) &&
              saleDt.isBefore(slots[i].endExclusive)) {
            salesSums[i] += scaledSale;
            break;
          }
        }
      }

      for (final pay in detail.payments) {
        final payDt = DateTime.tryParse(pay.paymentDate)?.toLocal();
        if (payDt == null) continue;
        final scaledPay = (pay.amountCents * share).round();
        for (var i = 0; i < slots.length; i++) {
          if (!payDt.isBefore(slots[i].start) &&
              payDt.isBefore(slots[i].endExclusive)) {
            collectedSums[i] += scaledPay;
            break;
          }
        }
      }
    }

    return [
      for (var i = 0; i < slots.length; i++)
        TrendBucket(
          label: slots[i].label,
          salesCents: salesSums[i],
          collectedCents: collectedSums[i],
        ),
    ];
  }
}

class _TimeSlot {
  const _TimeSlot({
    required this.label,
    required this.start,
    required this.endExclusive,
  });

  final String label;
  final DateTime start;
  final DateTime endExclusive;
}
