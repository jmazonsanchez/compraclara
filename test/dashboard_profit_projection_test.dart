import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/domain/models/dashboard_analytics.dart';
import 'package:compraclara/domain/models/inventory_models.dart';
import 'package:compraclara/domain/models/sales_models.dart';
import 'package:flutter_test/flutter_test.dart';

PurchaseSummary _buildSummary({
  int id = 1,
  int seq = 1,
  required int merchInvest,
  required int extraExpenses,
  required int effRevenue,
  required int effGrossProfit,
  required int reservedNet,
  required int remainingSaleVal,
}) {
  const now = '2026-12-13T18:00:00Z';
  return PurchaseSummary(
    purchase: PurchaseRow(
      id: id,
      uuid: 'p-$id',
      sequenceNumber: seq,
      categoryId: 1,
      name: 'STOCK $seq - BLUSAS [13-12-2026]',
      purchaseDate: now,
      status: PurchaseStatus.habilitada,
      allowsPartialPayments: false,
      additionalExpensesCents: extraExpenses,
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

  test(
    'DashboardAnalyticsBuilder consolida múltiples stocks, evolución 3 meses y salud de cobros',
    () {
      final s1 = _buildSummary(
        id: 1,
        seq: 1,
        merchInvest: 10000,
        extraExpenses: 1000,
        effRevenue: 10000,
        effGrossProfit: 5000,
        reservedNet: 2000,
        remainingSaleVal: 8000,
      );
      final s2 = _buildSummary(
        id: 2,
        seq: 2,
        merchInvest: 5000,
        extraExpenses: 0,
        effRevenue: 4000,
        effGrossProfit: 2000,
        reservedNet: 3000,
        remainingSaleVal: 3000,
      );

      final refNow = DateTime(2026, 12, 22, 12, 0);
      const cust = CustomerRow(
        id: 1,
        uuid: 'c-1',
        name: 'Cliente Demo',
        phoneCountryCode: '+593',
        isDeleted: false,
        createdAt: '2026-10-01T12:00:00Z',
        updatedAt: '2026-10-01T12:00:00Z',
      );

      final saleEfectivaOct = SaleWithDetails(
        sale: const SaleRow(
          id: 10,
          uuid: 's-10',
          saleCode: 'V-2026-0001',
          customerId: 1,
          channel: SaleChannel.adminLocal,
          saleDate: '2026-10-15T15:00:00Z',
          status: SaleStatus.efectiva,
          deliveryStatus: DeliveryStatus.entregado,
          isInstallment: false,
          paymentMethodSummary: PaymentMethod.efectivo,
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          productsSubtotalCents: 10000,
          discountTotalCents: 0,
          productsNetTotalCents: 10000,
          shippingFeeCents: 0,
          grandTotalCents: 10000,
          paidAmountCents: 10000,
          balanceDueCents: 0,
          createdAt: '2026-10-15T15:00:00Z',
          updatedAt: '2026-10-15T15:00:00Z',
        ),
        customer: cust,
        items: const [
          SaleItemDetail(
            item: SaleItemRow(
              id: 1,
              uuid: 'si-1',
              saleId: 10,
              purchaseId: 1,
              productId: 1,
              quantity: 5,
              unitCostSnapshotCents: 1000,
              originalUnitPriceCents: 2000,
              finalUnitPriceCents: 2000,
              itemDiscountCents: 0,
              proratedOrderDiscountCents: 0,
              netLineTotalCents: 10000,
              lineProfitCents: 5000,
            ),
            productName: 'Blusa',
            purchaseName: 'STOCK 1',
          ),
        ],
        payments: const [
          SalePaymentRow(
            id: 1,
            uuid: 'sp-1',
            saleId: 10,
            paymentDate: '2026-10-15T15:00:00Z',
            amountCents: 10000,
            paymentMethod: PaymentMethod.efectivo,
            isDeleted: false,
            createdAt: '2026-10-15T15:00:00Z',
            updatedAt: '2026-10-15T15:00:00Z',
          ),
        ],
      );

      final saleOverdueDic = SaleWithDetails(
        sale: const SaleRow(
          id: 11,
          uuid: 's-11',
          saleCode: 'V-2026-0002',
          customerId: 1,
          channel: SaleChannel.adminLocal,
          saleDate: '2026-12-10T15:00:00Z',
          status: SaleStatus.enAbonos,
          deliveryStatus: DeliveryStatus.porEntregar,
          isInstallment: true,
          nextPaymentDate: '2026-12-18T15:00:00Z',
          paymentMethodSummary: PaymentMethod.transferencia,
          orderDiscountType: OrderDiscountType.none,
          orderDiscountValue: 0,
          productsSubtotalCents: 5000,
          discountTotalCents: 0,
          productsNetTotalCents: 5000,
          shippingFeeCents: 0,
          grandTotalCents: 5000,
          paidAmountCents: 2000,
          balanceDueCents: 3000,
          createdAt: '2026-12-10T15:00:00Z',
          updatedAt: '2026-12-10T15:00:00Z',
        ),
        customer: cust,
        items: const [
          SaleItemDetail(
            item: SaleItemRow(
              id: 2,
              uuid: 'si-2',
              saleId: 11,
              purchaseId: 2,
              productId: 2,
              quantity: 2,
              unitCostSnapshotCents: 1000,
              originalUnitPriceCents: 2500,
              finalUnitPriceCents: 2500,
              itemDiscountCents: 0,
              proratedOrderDiscountCents: 0,
              netLineTotalCents: 5000,
              lineProfitCents: 3000,
            ),
            productName: 'Falda',
            purchaseName: 'STOCK 2',
          ),
        ],
        payments: const [
          SalePaymentRow(
            id: 2,
            uuid: 'sp-2',
            saleId: 11,
            paymentDate: '2026-12-10T15:00:00Z',
            amountCents: 2000,
            paymentMethod: PaymentMethod.transferencia,
            isDeleted: false,
            createdAt: '2026-12-10T15:00:00Z',
            updatedAt: '2026-12-10T15:00:00Z',
          ),
        ],
      );

      final data = DashboardAnalyticsBuilder.build(
        includedSummaries: [s1, s2],
        allSales: [saleEfectivaOct, saleOverdueDic],
        range: DashboardRange.months3,
        now: refNow,
      );

      expect(data.overview.stocksCount, 2);
      expect(data.overview.totalInvestmentCents, 16000);
      expect(data.overview.effectiveRevenueCents, 14000);
      expect(data.overview.netRealProfitCents, 6000);

      // 3 buckets mensuales: Oct, Nov, Dic
      expect(data.trendBuckets.map((b) => b.label).toList(), ['Oct', 'Nov', 'Dic']);
      expect(data.trendBuckets[0].salesCents, 10000);
      expect(data.trendBuckets[0].collectedCents, 10000);
      expect(data.trendBuckets[1].salesCents, 0);
      expect(data.trendBuckets[2].salesCents, 5000);
      expect(data.trendBuckets[2].collectedCents, 2000);

      // Salud de cobros: $100 efectivo + $20 transferencia cobrados, $30 vencido
      expect(data.collectionHealth.cashCollectedCents, 10000);
      expect(data.collectionHealth.transferCollectedCents, 2000);
      expect(data.collectionHealth.overdueCents, 3000);
      expect(data.collectionHealth.overdueCount, 1);
      expect(data.collectionHealth.collectionRatePercent, closeTo(80.0, 0.1));
      expect(data.stockComparison.length, 2);
    },
  );
}
