import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/models/inventory_models.dart';
import '../database/app_database.dart';

class InventoryRepository {
  InventoryRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Future<int> getNextPurchaseSequence() async {
    final rows = await _db.select(_db.purchases).get();
    if (rows.isEmpty) return 1;
    var maxSeq = 0;
    for (final r in rows) {
      if (r.sequenceNumber > maxSeq) maxSeq = r.sequenceNumber;
    }
    return maxSeq + 1;
  }

  Future<int> savePurchase({
    int? id,
    required int categoryId,
    required String name,
    required DateTime purchaseDate,
    required bool allowsPartialPayments,
    required int additionalExpensesCents,
    String? additionalExpensesNote,
    String? notes,
  }) async {
    if (name.trim().isEmpty) {
      throw ArgumentError('El nombre de la compra es obligatorio.');
    }
    if (additionalExpensesCents < 0) {
      throw ArgumentError('Los gastos adicionales no pueden ser negativos.');
    }
    final now = DateFormatter.nowIsoUtc();
    final dateIso = purchaseDate.toUtc().toIso8601String();

    if (id == null) {
      final seq = await getNextPurchaseSequence();
      return _db.into(_db.purchases).insert(
            PurchasesCompanion.insert(
              uuid: _uuid.v4(),
              sequenceNumber: seq,
              categoryId: categoryId,
              name: name.trim(),
              purchaseDate: dateIso,
              status: const Value(PurchaseStatus.habilitada),
              allowsPartialPayments: Value(allowsPartialPayments),
              additionalExpensesCents: Value(additionalExpensesCents),
              additionalExpensesNote: Value(_nullIfBlank(additionalExpensesNote)),
              notes: Value(_nullIfBlank(notes)),
              createdAt: now,
              updatedAt: now,
            ),
          );
    } else {
      await (_db.update(_db.purchases)..where((t) => t.id.equals(id))).write(
        PurchasesCompanion(
          categoryId: Value(categoryId),
          name: Value(name.trim()),
          purchaseDate: Value(dateIso),
          allowsPartialPayments: Value(allowsPartialPayments),
          additionalExpensesCents: Value(additionalExpensesCents),
          additionalExpensesNote: Value(_nullIfBlank(additionalExpensesNote)),
          notes: Value(_nullIfBlank(notes)),
          updatedAt: Value(now),
        ),
      );
      return id;
    }
  }

  Future<void> updatePurchaseStatus(int purchaseId, String status) async {
    if (!PurchaseStatus.all.contains(status)) {
      throw ArgumentError('Estado de compra inválido: $status');
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.purchases)..where((t) => t.id.equals(purchaseId)))
        .write(
      PurchasesCompanion(
        status: Value(status),
        updatedAt: Value(now),
      ),
    );
  }

  /// Sincroniza automáticamente el estado de una compra según su stock real:
  /// - Si estaba `HABILITADA`, tiene unidades registradas y llegó a 0 disponibles y 0 reservadas -> `COMPLETADA`.
  /// - Si estaba `COMPLETADA` y vuelve a tener unidades disponibles o reservadas (ej. por anulación o nuevo producto) -> `HABILITADA`.
  Future<void> syncPurchaseCompletionStatus(int purchaseId) async {
    final purchase = await (_db.select(
      _db.purchases,
    )..where((t) => t.id.equals(purchaseId) & t.isDeleted.equals(false)))
        .getSingleOrNull();
    if (purchase == null || purchase.status == PurchaseStatus.anulada) return;

    final products = await getProductsWithStock(purchaseId: purchaseId);
    final totalUnits = products.fold<int>(0, (s, p) => s + p.product.initialQty);
    final availableUnits = products.fold<int>(0, (s, p) => s + p.availableQty);
    final reservedUnits = products.fold<int>(0, (s, p) => s + p.reservedQty);

    if (purchase.status == PurchaseStatus.habilitada &&
        totalUnits > 0 &&
        availableUnits == 0 &&
        reservedUnits == 0) {
      await updatePurchaseStatus(purchaseId, PurchaseStatus.completada);
    } else if (purchase.status == PurchaseStatus.completada &&
        (availableUnits > 0 || reservedUnits > 0)) {
      await updatePurchaseStatus(purchaseId, PurchaseStatus.habilitada);
    }
  }

  Future<void> softDeletePurchase(int purchaseId) async {
    final saleItems = await (_db.select(
      _db.saleItems,
    )..where((t) => t.purchaseId.equals(purchaseId)))
        .get();
    if (saleItems.isNotEmpty) {
      final saleIds = saleItems.map((e) => e.saleId).toSet();
      final activeSales = await (_db.select(_db.sales)
            ..where(
              (s) =>
                  s.id.isIn(saleIds) &
                  s.status.isIn(SaleStatus.stockReserving),
            ))
          .get();
      if (activeSales.isNotEmpty) {
        throw StateError(
          'Esta compra tiene ${activeSales.length} venta(s) activa(s). '
          'Anúlalas primero o marca la compra como COMPLETADA.',
        );
      }
    }

    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.purchases)..where((t) => t.id.equals(purchaseId)))
        .write(
      PurchasesCompanion(
        status: const Value(PurchaseStatus.anulada),
        isDeleted: const Value(true),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  // ======================== PRODUCTS & STOCK ========================

  Future<List<ProductWithStock>> getProductsWithStock({
    int? purchaseId,
    bool onlyAvailable = false,
    bool onlyPublicCatalog = false,
    bool onlyEnabledPurchases = false,
  }) async {
    final purchases = await (_db.select(
      _db.purchases,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final purchaseMap = {for (final p in purchases) p.id: p};

    final categories = await _db.select(_db.categories).get();
    final categoryMap = {for (final c in categories) c.id: c.name};

    final productsQuery = _db.select(_db.products)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.id)]);
    if (purchaseId != null) {
      productsQuery.where((t) => t.purchaseId.equals(purchaseId));
    }
    if (onlyPublicCatalog) {
      productsQuery.where((t) => t.isPublicCatalog.equals(true));
    }
    final products = await productsQuery.get();
    if (products.isEmpty) return const [];

    final sales = await _db.select(_db.sales).get();
    final saleStatusMap = {for (final s in sales) s.id: s.status};

    final allSaleItems = await _db.select(_db.saleItems).get();
    final allAdjustments = await (_db.select(
      _db.stockAdjustments,
    )..where((t) => t.isDeleted.equals(false)))
        .get();

    final soldByProduct = <int, int>{};
    final reservedByProduct = <int, int>{};
    final activeSalesByProduct = <int, Set<int>>{};

    for (final item in allSaleItems) {
      final status = saleStatusMap[item.saleId];
      if (status == SaleStatus.efectiva) {
        soldByProduct[item.productId] =
            (soldByProduct[item.productId] ?? 0) + item.quantity;
        activeSalesByProduct
            .putIfAbsent(item.productId, () => <int>{})
            .add(item.saleId);
      } else if (status == SaleStatus.pendiente ||
          status == SaleStatus.enAbonos) {
        reservedByProduct[item.productId] =
            (reservedByProduct[item.productId] ?? 0) + item.quantity;
        activeSalesByProduct
            .putIfAbsent(item.productId, () => <int>{})
            .add(item.saleId);
      }
    }

    final adjustedByProduct = <int, int>{};
    for (final adj in allAdjustments) {
      adjustedByProduct[adj.productId] =
          (adjustedByProduct[adj.productId] ?? 0) + adj.quantity;
    }

    final results = <ProductWithStock>[];
    for (final prod in products) {
      final purchase = purchaseMap[prod.purchaseId];
      if (purchase == null) continue;
      if (onlyEnabledPurchases &&
          purchase.status != PurchaseStatus.habilitada) {
        continue;
      }

      final item = ProductWithStock(
        product: prod,
        purchaseName: purchase.name,
        purchaseStatus: purchase.status,
        purchaseAllowsPartialPayments: purchase.allowsPartialPayments,
        categoryName: categoryMap[prod.categoryId] ?? 'Sin categoría',
        soldQty: soldByProduct[prod.id] ?? 0,
        reservedQty: reservedByProduct[prod.id] ?? 0,
        adjustedOutQty: adjustedByProduct[prod.id] ?? 0,
        activeSalesCount: activeSalesByProduct[prod.id]?.length ?? 0,
      );

      if (onlyAvailable && item.availableQty <= 0) continue;
      results.add(item);
    }
    return results;
  }

  Future<int> saveProduct({
    int? id,
    required int purchaseId,
    required int categoryId,
    required String name,
    required String gender,
    required int initialQty,
    required int costPriceCents,
    required int salePriceCents,
    bool isPublicCatalog = true,
    String? sku,
    String? size,
    String? color,
    String? brand,
    String? notes,
    String? imagePath,
    bool updateImage = false,
  }) async {
    if (name.trim().isEmpty) {
      throw ArgumentError('El nombre del producto es obligatorio.');
    }
    if (initialQty <= 0) {
      throw ArgumentError('La cantidad inicial debe ser mayor a 0.');
    }
    if (costPriceCents < 0 || salePriceCents < 0) {
      throw ArgumentError('Los precios no pueden ser negativos.');
    }

    final now = DateFormatter.nowIsoUtc();

    if (id == null) {
      final newId = await _db.into(_db.products).insert(
            ProductsCompanion.insert(
              uuid: _uuid.v4(),
              purchaseId: purchaseId,
              categoryId: categoryId,
              sku: Value(_nullIfBlank(sku)),
              name: name.trim(),
              gender: Value(gender),
              size: Value(_nullIfBlank(size)),
              color: Value(_nullIfBlank(color)),
              brand: Value(_nullIfBlank(brand)),
              initialQty: Value(initialQty),
              costPriceCents: costPriceCents,
              salePriceCents: salePriceCents,
              isPublicCatalog: Value(isPublicCatalog),
              imagePath: Value(imagePath),
              notes: Value(_nullIfBlank(notes)),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await syncPurchaseCompletionStatus(purchaseId);
      return newId;
    } else {
      // Regla estricta: permitir editar cantidad inicial solo si >= vendidas + reservadas + salidas sin venta.
      final stockList = await getProductsWithStock(purchaseId: purchaseId);
      final current = stockList.where((p) => p.product.id == id).firstOrNull;
      if (current != null && initialQty < current.committedQty) {
        throw StateError(
          'No puedes reducir la cantidad a $initialQty porque ya hay '
          '${current.committedQty} unidad(es) comprometidas '
          '(${current.soldQty} vendidas, ${current.reservedQty} reservadas, '
          '${current.adjustedOutQty} salidas sin venta).',
        );
      }

      await (_db.update(_db.products)..where((t) => t.id.equals(id))).write(
        ProductsCompanion(
          categoryId: Value(categoryId),
          sku: Value(_nullIfBlank(sku)),
          name: Value(name.trim()),
          gender: Value(gender),
          size: Value(_nullIfBlank(size)),
          color: Value(_nullIfBlank(color)),
          brand: Value(_nullIfBlank(brand)),
          initialQty: Value(initialQty),
          costPriceCents: Value(costPriceCents),
          salePriceCents: Value(salePriceCents),
          isPublicCatalog: Value(isPublicCatalog),
          imagePath: updateImage ? Value(imagePath) : const Value.absent(),
          notes: Value(_nullIfBlank(notes)),
          updatedAt: Value(now),
        ),
      );
      await syncPurchaseCompletionStatus(purchaseId);
      return id;
    }
  }

  /// Duplica un producto en 1 toque (ideal para misma prenda en distinta talla/color).
  Future<int> duplicateProduct(int productId) async {
    final original = await (_db.select(
      _db.products,
    )..where((t) => t.id.equals(productId)))
        .getSingle();
    final now = DateFormatter.nowIsoUtc();
    final newId = await _db.into(_db.products).insert(
          ProductsCompanion.insert(
            uuid: _uuid.v4(),
            purchaseId: original.purchaseId,
            categoryId: original.categoryId,
            sku: Value(
              original.sku == null ? null : '${original.sku}-COPY',
            ),
            name: '${original.name} (Copia)',
            gender: Value(original.gender),
            size: Value(original.size),
            color: Value(original.color),
            brand: Value(original.brand),
            initialQty: const Value(1),
            costPriceCents: original.costPriceCents,
            salePriceCents: original.salePriceCents,
            isPublicCatalog: Value(original.isPublicCatalog),
            imagePath: Value(original.imagePath),
            notes: Value(original.notes),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await syncPurchaseCompletionStatus(original.purchaseId);
    return newId;
  }

  /// Regla estricta de eliminación lógica de producto:
  /// - Bloquea si tiene ventas activas (`PENDIENTE`, `EN_ABONOS`, `EFECTIVA`) y sugiere anularlas primero.
  /// - Si está libre, marca `isDeleted = true` recalculando inversión de compra automáticamente.
  Future<void> deleteProductLogical(int productId) async {
    final product = await (_db.select(
      _db.products,
    )..where((t) => t.id.equals(productId)))
        .getSingle();

    final items = await (_db.select(
      _db.saleItems,
    )..where((t) => t.productId.equals(productId)))
        .get();

    if (items.isNotEmpty) {
      final saleIds = items.map((e) => e.saleId).toSet();
      final activeSales = await (_db.select(_db.sales)
            ..where(
              (s) =>
                  s.id.isIn(saleIds) &
                  s.status.isIn(SaleStatus.stockReserving),
            ))
          .get();
      if (activeSales.isNotEmpty) {
        throw ProductHasSalesException(
          productName: product.name,
          saleCodes: activeSales.map((s) => s.saleCode).toList(),
          saleIds: activeSales.map((s) => s.id).toList(),
        );
      }
    }

    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.products)..where((t) => t.id.equals(productId)))
        .write(
      ProductsCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  /// Registra una salida sin venta (Uso propio / Regalo / Merma).
  /// Descuenta stock disponible sin contar como venta ni reducir la inversión pagada.
  Future<int> registerStockAdjustment({
    required int productId,
    required String adjustmentType,
    required int quantity,
    String? reason,
  }) async {
    if (!StockAdjustmentType.all.contains(adjustmentType)) {
      throw ArgumentError('Tipo de salida inválido.');
    }
    if (quantity <= 0) {
      throw ArgumentError('La cantidad debe ser mayor a 0.');
    }

    final product = await (_db.select(
      _db.products,
    )..where((t) => t.id.equals(productId)))
        .getSingle();

    final list = await getProductsWithStock(purchaseId: product.purchaseId);
    final current = list.firstWhere((p) => p.product.id == productId);
    if (quantity > current.availableQty) {
      throw StateError(
        'Stock insuficiente: solo hay ${current.availableQty} unidad(es) disponible(s).',
      );
    }

    final now = DateFormatter.nowIsoUtc();
    final adjId = await _db.into(_db.stockAdjustments).insert(
          StockAdjustmentsCompanion.insert(
            uuid: _uuid.v4(),
            purchaseId: product.purchaseId,
            productId: productId,
            adjustmentType: adjustmentType,
            quantity: quantity,
            unitCostSnapshotCents: product.costPriceCents,
            reason: Value(_nullIfBlank(reason)),
            adjustmentDate: now,
            createdAt: now,
            updatedAt: now,
          ),
        );
    await syncPurchaseCompletionStatus(product.purchaseId);
    return adjId;
  }

  Future<List<StockAdjustmentRow>> getAdjustmentsForPurchase(int purchaseId) {
    return (_db.select(_db.stockAdjustments)
          ..where(
            (t) => t.purchaseId.equals(purchaseId) & t.isDeleted.equals(false),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.adjustmentDate)]))
        .get();
  }

  // ======================== PURCHASE SUMMARIES & DASHBOARD ========================

  Future<List<PurchaseSummary>> getPurchaseSummaries({
    String? statusFilter,
    int? categoryIdFilter,
  }) async {
    final query = _db.select(_db.purchases)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.sequenceNumber)]);
    if (statusFilter != null && statusFilter.isNotEmpty) {
      query.where((t) => t.status.equals(statusFilter));
    }
    if (categoryIdFilter != null) {
      query.where((t) => t.categoryId.equals(categoryIdFilter));
    }

    final purchases = await query.get();
    if (purchases.isEmpty) return const [];

    final categories = await _db.select(_db.categories).get();
    final catMap = {for (final c in categories) c.id: c.name};

    final allProducts = await (_db.select(
      _db.products,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final allSales = await _db.select(_db.sales).get();
    final salesMap = {for (final s in allSales) s.id: s};
    final allItems = await _db.select(_db.saleItems).get();
    final allPayments = await (_db.select(
      _db.salePayments,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final allAdjustments = await (_db.select(
      _db.stockAdjustments,
    )..where((t) => t.isDeleted.equals(false)))
        .get();

    // Agrupar pagos activos por saleId
    final paymentsBySale = <int, List<SalePaymentRow>>{};
    for (final p in allPayments) {
      paymentsBySale.putIfAbsent(p.saleId, () => []).add(p);
    }

    // Construir resumen por compra
    final summaries = <PurchaseSummary>[];
    for (final purchase in purchases) {
      final prods =
          allProducts.where((p) => p.purchaseId == purchase.id).toList();
      final prodMap = {for (final p in prods) p.id: p};

      final items = allItems.where((i) => i.purchaseId == purchase.id).toList();
      final adjs =
          allAdjustments.where((a) => a.purchaseId == purchase.id).toList();

      var totalUnits = 0;
      var merchInvest = 0;
      for (final p in prods) {
        totalUnits += p.initialQty;
        merchInvest += p.initialQty * p.costPriceCents;
      }

      var soldUnits = 0;
      var reservedUnits = 0;
      var effRevenue = 0;
      var effProfit = 0;
      var reservedProductsNet = 0;
      final genderCounts = <String, int>{
        ProductGender.mujer: 0,
        ProductGender.hombre: 0,
        ProductGender.unisex: 0,
      };

      // Subtotales por venta para esta compra (para prorratear abonos/envíos)
      final salePurchaseNet = <int, int>{};
      final soldPerProduct = <int, int>{};
      final reservedPerProduct = <int, int>{};

      for (final item in items) {
        final sale = salesMap[item.saleId];
        if (sale == null || sale.status == SaleStatus.cancelada) continue;

        salePurchaseNet[sale.id] =
            (salePurchaseNet[sale.id] ?? 0) + item.netLineTotalCents;

        if (sale.status == SaleStatus.efectiva) {
          soldUnits += item.quantity;
          effRevenue += item.netLineTotalCents;
          effProfit += item.lineProfitCents;
          soldPerProduct[item.productId] =
              (soldPerProduct[item.productId] ?? 0) + item.quantity;
          final g = prodMap[item.productId]?.gender ?? ProductGender.unisex;
          genderCounts[g] = (genderCounts[g] ?? 0) + item.quantity;
        } else if (sale.status == SaleStatus.pendiente ||
            sale.status == SaleStatus.enAbonos) {
          reservedUnits += item.quantity;
          reservedProductsNet += item.netLineTotalCents;
          reservedPerProduct[item.productId] =
              (reservedPerProduct[item.productId] ?? 0) + item.quantity;
        }
      }

      var adjustedOutUnits = 0;
      var adjustmentsCost = 0;
      final adjPerProduct = <int, int>{};
      for (final a in adjs) {
        adjustedOutUnits += a.quantity;
        adjustmentsCost += a.quantity * a.unitCostSnapshotCents;
        adjPerProduct[a.productId] =
            (adjPerProduct[a.productId] ?? 0) + a.quantity;
      }

      var availableUnits = 0;
      var remCost = 0;
      var remSaleVal = 0;
      for (final p in prods) {
        final committed = (soldPerProduct[p.id] ?? 0) +
            (reservedPerProduct[p.id] ?? 0) +
            (adjPerProduct[p.id] ?? 0);
        final avail = (p.initialQty - committed).clamp(0, p.initialQty);
        availableUnits += avail;
        remCost += avail * p.costPriceCents;
        remSaleVal += avail * p.salePriceCents;
      }

      // Calcular abonos cobrados, saldos pendientes, envíos y desglose método pago
      var paidInstallments = 0;
      var pendingProducts = 0;
      var shippingTotal = 0;
      var cashCollected = 0;
      var transferCollected = 0;
      var cashCount = 0;
      var transferCount = 0;

      for (final entry in salePurchaseNet.entries) {
        final sale = salesMap[entry.key]!;
        final purchasePart = entry.value;
        final ratio = sale.productsNetTotalCents > 0
            ? (purchasePart / sale.productsNetTotalCents)
            : 1.0;

        // Envío asociado proporcional (mostrado aparte, nunca en ganancias)
        shippingTotal += (sale.shippingFeeCents * ratio).round();

        // Pagos recibidos de esta venta (fuente única: sale_payments)
        final salePays = paymentsBySale[sale.id] ?? const [];
        for (final pay in salePays) {
          // Proporción atribuible a productos de esta compra (excluyendo envío para consistencia de caja)
          final productRatioOfGrand = sale.grandTotalCents > 0
              ? (purchasePart / sale.grandTotalCents)
              : 0.0;
          final attributed = (pay.amountCents * productRatioOfGrand).round();
          if (pay.paymentMethod == PaymentMethod.efectivo) {
            cashCollected += attributed;
            cashCount += 1;
          } else {
            transferCollected += attributed;
            transferCount += 1;
          }
        }

        if (sale.status == SaleStatus.pendiente) {
          pendingProducts += purchasePart;
        } else if (sale.status == SaleStatus.enAbonos) {
          final paidRatio = sale.grandTotalCents > 0
              ? (sale.paidAmountCents / sale.grandTotalCents).clamp(0.0, 1.0)
              : 0.0;
          final paidForPurchase = (purchasePart * paidRatio).round();
          paidInstallments += paidForPurchase;
          pendingProducts += (purchasePart - paidForPurchase).clamp(0, purchasePart);
        }
      }

      summaries.add(
        PurchaseSummary(
          purchase: purchase,
          categoryName: catMap[purchase.categoryId] ?? 'Sin categoría',
          activeProductsCount: prods.length,
          totalUnits: totalUnits,
          soldUnits: soldUnits,
          reservedUnits: reservedUnits,
          adjustedOutUnits: adjustedOutUnits,
          availableUnits: availableUnits,
          merchandiseInvestmentCents: merchInvest,
          additionalExpensesCents: purchase.additionalExpensesCents,
          effectiveRevenueCents: effRevenue,
          effectiveGrossProfitCents: effProfit,
          reservedProductsNetCents: reservedProductsNet,
          paidInstallmentsCents: paidInstallments,
          pendingProductsAmountCents: pendingProducts,
          shippingTotalCents: shippingTotal,
          adjustmentsCostCents: adjustmentsCost,
          remainingStockCostCents: remCost,
          remainingStockSaleValueCents: remSaleVal,
          cashCollectedCents: cashCollected,
          transferCollectedCents: transferCollected,
          cashCount: cashCount,
          transferCount: transferCount,
          genderBreakdown: genderCounts,
        ),
      );
    }

    return summaries;
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
