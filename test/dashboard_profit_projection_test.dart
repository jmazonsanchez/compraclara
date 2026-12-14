import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/domain/models/inventory_models.dart';
import 'package:flutter_test/flutter_test.dart';

PurchaseSummary _buildSummary({
  required int merchInvest,
  required int extraExpenses,
  required int effRevenue,
  required int effGrossProfit,
  required int reservedNet,
  required int remainingSaleVal,
}) {
  const now = '2026-12-13T18:00:00Z';
  return PurchaseSummary(
    purchase: const PurchaseRow(
      id: 1,
      uuid: 'p-1',
      sequenceNumber: 1,
      categoryId: 1,
      name: 'STOCK 1 - BLUSAS [13-12-2026]',
      purchaseDate: now,
      status: PurchaseStatus.habilitada,
      allowsPartialPayments: false,
      additionalExpensesCents: 0,
      isDeleted: false,
      createdAt: now,
      updatedAt: now,
    ),
    categoryName: 'Blusas',
    activeProductsCount: 1,
    totalUnits: 10,
    soldUnits: effRevenue ~/ 2000,
    reservedUnits: reservedNet ~/ 2000,
    adjustedOutUnits: 0,
    availableUnits: remainingSaleVal ~/ 2000,
    merchandiseInvestmentCents: merchInvest,
    additionalExpensesCents: extraExpenses,
    effectiveRevenueCents: effRevenue,
    effectiveGrossProfitCents: effGrossProfit,
    reservedProductsNetCents: reservedNet,
    paidInstallmentsCents: 0,
    pendingProductsAmountCents: reservedNet,
    shippingTotalCents: 0,
    adjustmentsCostCents: 0,
    remainingStockCostCents: (remainingSaleVal ~/ 2000) * 1000,
    remainingStockSaleValueCents: remainingSaleVal,
    cashCollectedCents: effRevenue,
    transferCollectedCents: 0,
    cashCount: effRevenue > 0 ? 1 : 0,
    transferCount: 0,
    genderBreakdown: const {
      ProductGender.mujer: 5,
      ProductGender.hombre: 0,
      ProductGender.unisex: 0,
    },
  );
}

void main() {
  test('Dashboard calcula ganancia total aproximada al vender todo y % ganado', () {
    // 10 blusas costo $10 ($100) + gastos $10 => inversión $110. Venta $20 c/u => total est. $200 => ganancia aprox $90.
    final initial = _buildSummary(
      merchInvest: 10000,
      extraExpenses: 1000,
      effRevenue: 0,
      effGrossProfit: 0,
      reservedNet: 0,
      remainingSaleVal: 20000,
    );
    expect(initial.projectedTotalRevenueCents, 20000);
    expect(initial.projectedTotalProfitCents, 9000); // $90.00
    expect(initial.earnedProfitPercent, 0.0);

    // 5 blusas vendidas efectivas ($100 ingreso, $50 bruta, $40 neta tras $10 gastos) + 5 disponibles ($100)
    final halfway = _buildSummary(
      merchInvest: 10000,
      extraExpenses: 1000,
      effRevenue: 10000,
      effGrossProfit: 5000,
      reservedNet: 0,
      remainingSaleVal: 10000,
    );
    expect(halfway.projectedTotalProfitCents, 9000); // sigue $90.00
    expect(halfway.netRealProfitCents, 4000); // $40.00 ganados
    expect(halfway.earnedProfitPercent, closeTo(44.44, 0.1));

    // 10 blusas vendidas (100% vendido)
    final full = _buildSummary(
      merchInvest: 10000,
      extraExpenses: 1000,
      effRevenue: 20000,
      effGrossProfit: 10000,
      reservedNet: 0,
      remainingSaleVal: 0,
    );
    expect(full.projectedTotalProfitCents, 9000);
    expect(full.netRealProfitCents, 9000);
    expect(full.earnedProfitPercent, closeTo(100.0, 0.01));
  });
}
