import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/local_notification_service.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/money_math.dart';
import '../../domain/models/sales_models.dart';
import '../database/app_database.dart';
import 'inventory_repository.dart';

class SalesRepository {
  SalesRepository(
    this._db,
    this._inventoryRepo,
    this._notifications,
  );

  final AppDatabase _db;
  final InventoryRepository _inventoryRepo;
  final LocalNotificationService _notifications;
  static const _uuid = Uuid();

  Future<String> generateNextSaleCode() async {
    final year = DateTime.now().year;
    final prefix = 'V-$year-';
    final all = await _db.select(_db.sales).get();
    var maxNum = 0;
    for (final s in all) {
      if (s.saleCode.startsWith(prefix)) {
        final suffix = int.tryParse(s.saleCode.substring(prefix.length)) ?? 0;
        if (suffix > maxNum) maxNum = suffix;
      }
    }
    final nextNum = maxNum + 1;
    return '$prefix${nextNum.toString().padLeft(4, '0')}';
  }

  Future<List<SaleWithDetails>> getSalesWithDetails({
    String? statusFilter,
    String? deliveryFilter,
    int? purchaseIdFilter,
  }) async {
    final query = _db.select(_db.sales)
      ..orderBy([(t) => OrderingTerm.desc(t.saleDate), (t) => OrderingTerm.desc(t.id)]);
    if (statusFilter != null && statusFilter.isNotEmpty) {
      query.where((t) => t.status.equals(statusFilter));
    }
    if (deliveryFilter != null && deliveryFilter.isNotEmpty) {
      query.where(
        (t) =>
            t.deliveryStatus.equals(deliveryFilter) &
            t.status.isNotValue(SaleStatus.cancelada),
      );
    }

    final sales = await query.get();
    if (sales.isEmpty) return const [];

    final customers = await _db.select(_db.customers).get();
    final custMap = {for (final c in customers) c.id: c};

    final products = await _db.select(_db.products).get();
    final prodMap = {for (final p in products) p.id: p.name};

    final purchases = await _db.select(_db.purchases).get();
    final purchMap = {for (final p in purchases) p.id: p.name};

    final allItems = await _db.select(_db.saleItems).get();
    final allPayments = await (_db.select(_db.salePayments)
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.paymentDate)]))
        .get();
    final allInstallments = await (_db.select(_db.saleInstallments)
          ..orderBy([(t) => OrderingTerm.asc(t.installmentNumber)]))
        .get();

    final itemsBySale = <int, List<SaleItemDetail>>{};
    for (final it in allItems) {
      itemsBySale.putIfAbsent(it.saleId, () => []).add(
            SaleItemDetail(
              item: it,
              productName: prodMap[it.productId] ?? 'Producto #${it.productId}',
              purchaseName:
                  purchMap[it.purchaseId] ?? 'Compra #${it.purchaseId}',
            ),
          );
    }

    final paymentsBySale = <int, List<SalePaymentRow>>{};
    for (final p in allPayments) {
      paymentsBySale.putIfAbsent(p.saleId, () => []).add(p);
    }

    final installmentsBySale = <int, List<SaleInstallmentRow>>{};
    for (final inst in allInstallments) {
      installmentsBySale.putIfAbsent(inst.saleId, () => []).add(inst);
    }

    final result = <SaleWithDetails>[];
    for (final s in sales) {
      final items = itemsBySale[s.id] ?? const [];
      if (purchaseIdFilter != null &&
          !items.any((i) => i.item.purchaseId == purchaseIdFilter)) {
        continue;
      }
      final customer = custMap[s.customerId];
      if (customer == null) continue;
      result.add(
        SaleWithDetails(
          sale: s,
          customer: customer,
          items: items,
          payments: paymentsBySale[s.id] ?? const [],
          installments: installmentsBySale[s.id] ?? const [],
        ),
      );
    }
    return result;
  }

  Future<SaleWithDetails?> getSaleDetail(int saleId) async {
    final all = await getSalesWithDetails();
    return all.where((e) => e.sale.id == saleId).firstOrNull;
  }

  /// Crea una nueva venta o edita una venta que aún está en estado `PENDIENTE`.
  /// - Valida stock disponible atómicamente.
  /// - Aplica prorrateo exacto en centavos para descuentos globales multi-compra.
  /// - Mantiene `shippingFeeCents` completamente separado de los productos.
  /// - Si `isInstallment == true`, valida que todas las compras del carrito
  ///   permitan abonos parciales y exige `nextPaymentDate` mientras haya saldo.
  Future<int> saveSale({
    int? editingSaleId,
    required int customerId,
    required List<CartLineInput> lines,
    required String orderDiscountType,
    required double orderDiscountValue,
    required int shippingFeeCents,
    required bool isInstallment,
    DateTime? nextPaymentDate,
    List<InstallmentPlanInput>? installmentPlan,
    String? initialPaymentMethod,
    int initialPaymentCents = 0,
    String? initialReceiptImagePath,
    int? initialBankAccountId,
    String? notes,
  }) async {
    if (lines.isEmpty) {
      throw ArgumentError('Agrega al menos un producto a la venta.');
    }
    if (shippingFeeCents < 0) {
      throw ArgumentError('El valor de envío no puede ser negativo.');
    }

    if (isInstallment) {
      final disallowed = lines.where((l) => !l.purchaseAllowsPartialPayments);
      if (disallowed.isNotEmpty) {
        throw StateError(
          'No puedes activar abonos parciales porque "${disallowed.first.productName}" '
          'pertenece a "${disallowed.first.purchaseName}" que no permite pagos por partes.',
        );
      }
    }

    // Calcular totales exactos en centavos
    final productsSubtotalCents =
        lines.fold<int>(0, (sum, l) => sum + l.grossLineCents);
    final itemDiscountsSum =
        lines.fold<int>(0, (sum, l) => sum + l.itemDiscountCents);
    final lineAfterItemDiscounts =
        lines.map((l) => l.afterItemDiscountCents).toList();
    final baseForOrderDiscount =
        lineAfterItemDiscounts.fold<int>(0, (a, b) => a + b);

    final int orderDiscountCents;
    if (orderDiscountType == OrderDiscountType.fixed) {
      orderDiscountCents =
          (orderDiscountValue * 100).round().clamp(0, baseForOrderDiscount);
    } else if (orderDiscountType == OrderDiscountType.percent) {
      orderDiscountCents = MoneyMath.percentDiscountCents(
        baseForOrderDiscount,
        orderDiscountValue,
      );
    } else {
      orderDiscountCents = 0;
    }

    final prorated = MoneyMath.prorateDiscountCents(
      lineBaseSubtotalsCents: lineAfterItemDiscounts,
      orderDiscountCents: orderDiscountCents,
    );

    final totalDiscountCents = itemDiscountsSum + orderDiscountCents;
    final productsNetTotalCents =
        (productsSubtotalCents - totalDiscountCents).clamp(0, productsSubtotalCents);
    final grandTotalCents = productsNetTotalCents + shippingFeeCents;

    if (initialPaymentCents < 0 || initialPaymentCents > grandTotalCents) {
      throw ArgumentError(
        'El pago inicial debe estar entre \$0.00 y el total de la venta.',
      );
    }
    if (initialPaymentCents > 0) {
      if (initialPaymentMethod == PaymentMethod.transferencia &&
          (initialReceiptImagePath == null || initialReceiptImagePath.isEmpty)) {
        throw ArgumentError(
          'Para confirmar un pago por transferencia debes adjuntar el comprobante.',
        );
      }
      if (!isInstallment && initialPaymentCents != grandTotalCents) {
        throw ArgumentError(
          'Sin modalidad de abonos parciales, el pago debe cubrir el 100% del total.',
        );
      }
    }

    // Validar plan de diferidos (hasta máximo 6 cuotas cuya suma == total venta)
    final normalizedPlan = (isInstallment &&
            installmentPlan != null &&
            installmentPlan.isNotEmpty)
        ? installmentPlan
        : null;

    if (normalizedPlan != null) {
      if (normalizedPlan.length > AppConstants.maxInstallments) {
        throw ArgumentError(
          'Puedes agregar hasta un máximo de ${AppConstants.maxInstallments} diferidos.',
        );
      }
      for (var i = 0; i < normalizedPlan.length; i++) {
        if (normalizedPlan[i].amountCents <= 0) {
          throw ArgumentError(
            'El monto del diferido #${i + 1} debe ser mayor a \$0.00.',
          );
        }
      }
      final sumPlanCents =
          normalizedPlan.fold<int>(0, (s, item) => s + item.amountCents);
      if (sumPlanCents != grandTotalCents) {
        throw ArgumentError(
          'La suma de todos los diferidos (\$${(sumPlanCents / 100).toStringAsFixed(2)}) '
          'debe ser igual al total de la venta (\$${(grandTotalCents / 100).toStringAsFixed(2)}).',
        );
      }
    }

    final balanceDueCents = grandTotalCents - initialPaymentCents;
    DateTime? effectiveNextPaymentDate = nextPaymentDate;
    if (normalizedPlan != null && balanceDueCents > 0) {
      // Determinar cuál cuota queda pendiente tras el abono inicial (si hubo)
      var remainingInitial = initialPaymentCents;
      DateTime? firstUnpaidDue;
      for (final item in normalizedPlan) {
        if (remainingInitial >= item.amountCents) {
          remainingInitial -= item.amountCents;
        } else {
          firstUnpaidDue = item.dueDate;
          break;
        }
      }
      effectiveNextPaymentDate = firstUnpaidDue ?? normalizedPlan.first.dueDate;
    }

    if (isInstallment && balanceDueCents > 0 && effectiveNextPaymentDate == null) {
      throw ArgumentError(
        'En ventas con abonos parciales debes indicar la fecha de cobro.',
      );
    }

    final String status;
    if (grandTotalCents == 0 && initialPaymentMethod != null) {
      status = SaleStatus.efectiva;
    } else if (initialPaymentCents == grandTotalCents && grandTotalCents > 0) {
      status = SaleStatus.efectiva;
    } else if (initialPaymentCents > 0) {
      status = SaleStatus.enAbonos;
    } else {
      status = SaleStatus.pendiente;
    }

    final String paymentSummary;
    if (initialPaymentCents <= 0) {
      paymentSummary = PaymentMethod.porDefinir;
    } else {
      paymentSummary = initialPaymentMethod ?? PaymentMethod.efectivo;
    }

    final now = DateFormatter.nowIsoUtc();

    final saleId = await _db.transaction(() async {
      // Si estamos editando, verificar que sea PENDIENTE y liberar sus líneas previas antes de validar stock
      if (editingSaleId != null) {
        final existing = await (_db.select(
          _db.sales,
        )..where((t) => t.id.equals(editingSaleId)))
            .getSingle();
        if (existing.status != SaleStatus.pendiente) {
          throw StateError(
            'Solo se pueden editar ventas en estado PENDIENTE. '
            'Las ventas EFECTIVAS o EN ABONOS no permiten modificar productos.',
          );
        }
        await (_db.delete(
          _db.saleItems,
        )..where((t) => t.saleId.equals(editingSaleId)))
            .go();
        await (_db.delete(
          _db.saleInstallments,
        )..where((t) => t.saleId.equals(editingSaleId)))
            .go();
      }

      // Validar stock real actual en SQLite acumulando cantidades por producto
      final stockList = await _inventoryRepo.getProductsWithStock();
      final stockMap = {for (final p in stockList) p.product.id: p};
      final requestedByProduct = <int, int>{};
      final nameByProduct = <int, String>{};
      for (final line in lines) {
        if (line.quantity <= 0) {
          throw ArgumentError('La cantidad debe ser mayor a 0.');
        }
        requestedByProduct[line.productId] =
            (requestedByProduct[line.productId] ?? 0) + line.quantity;
        nameByProduct[line.productId] = line.productName;
      }
      for (final entry in requestedByProduct.entries) {
        final current = stockMap[entry.key];
        final prodName = nameByProduct[entry.key] ?? '#${entry.key}';
        if (current == null) {
          throw StateError('Producto "$prodName" no encontrado.');
        }
        if (entry.value > current.availableQty) {
          throw StateError(
            'Stock insuficiente para "$prodName": '
            'solicitaste ${entry.value} y hay ${current.availableQty} disponible(s).',
          );
        }
      }

      late final int targetSaleId;
      if (editingSaleId == null) {
        final code = await generateNextSaleCode();
        targetSaleId = await _db.into(_db.sales).insert(
              SalesCompanion.insert(
                uuid: _uuid.v4(),
                saleCode: code,
                customerId: customerId,
                saleDate: now,
                status: Value(status),
                deliveryStatus: const Value(DeliveryStatus.porEntregar),
                isInstallment: Value(isInstallment),
                nextPaymentDate: Value(
                  balanceDueCents > 0
                      ? effectiveNextPaymentDate?.toUtc().toIso8601String()
                      : null,
                ),
                paymentMethodSummary: Value(paymentSummary),
                orderDiscountType: Value(orderDiscountType),
                orderDiscountValue: Value(orderDiscountValue),
                productsSubtotalCents: Value(productsSubtotalCents),
                discountTotalCents: Value(totalDiscountCents),
                productsNetTotalCents: Value(productsNetTotalCents),
                shippingFeeCents: Value(shippingFeeCents),
                grandTotalCents: Value(grandTotalCents),
                paidAmountCents: Value(initialPaymentCents),
                balanceDueCents: Value(balanceDueCents),
                notes: Value(_nullIfBlank(notes)),
                confirmedAt: Value(status == SaleStatus.efectiva ? now : null),
                createdAt: now,
                updatedAt: now,
              ),
            );
      } else {
        targetSaleId = editingSaleId;
        await (_db.update(_db.sales)..where((t) => t.id.equals(editingSaleId)))
            .write(
          SalesCompanion(
            customerId: Value(customerId),
            status: Value(status),
            isInstallment: Value(isInstallment),
            nextPaymentDate: Value(
              balanceDueCents > 0
                  ? effectiveNextPaymentDate?.toUtc().toIso8601String()
                  : null,
            ),
            paymentMethodSummary: Value(paymentSummary),
            orderDiscountType: Value(orderDiscountType),
            orderDiscountValue: Value(orderDiscountValue),
            productsSubtotalCents: Value(productsSubtotalCents),
            discountTotalCents: Value(totalDiscountCents),
            productsNetTotalCents: Value(productsNetTotalCents),
            shippingFeeCents: Value(shippingFeeCents),
            grandTotalCents: Value(grandTotalCents),
            paidAmountCents: Value(initialPaymentCents),
            balanceDueCents: Value(balanceDueCents),
            notes: Value(_nullIfBlank(notes)),
            confirmedAt: Value(status == SaleStatus.efectiva ? now : null),
            updatedAt: Value(now),
          ),
        );
      }

      // Insertar líneas de venta
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        final proratedDisc = prorated[i];
        final netLineTotal =
            (line.afterItemDiscountCents - proratedDisc).clamp(0, line.grossLineCents);
        final lineProfit = MoneyMath.lineProfitCents(
          netLineTotalCents: netLineTotal,
          unitCostCents: line.unitCostCents,
          quantity: line.quantity,
        );
        await _db.into(_db.saleItems).insert(
              SaleItemsCompanion.insert(
                uuid: _uuid.v4(),
                saleId: targetSaleId,
                purchaseId: line.purchaseId,
                productId: line.productId,
                quantity: line.quantity,
                unitCostSnapshotCents: line.unitCostCents,
                originalUnitPriceCents: line.originalUnitPriceCents,
                finalUnitPriceCents: line.finalUnitPriceCents,
                itemDiscountCents: Value(line.itemDiscountCents),
                proratedOrderDiscountCents: Value(proratedDisc),
                netLineTotalCents: netLineTotal,
                lineProfitCents: lineProfit,
              ),
            );
      }

      // Registrar pago inicial en la fuente única `sale_payments`
      if (initialPaymentCents > 0) {
        await _db.into(_db.salePayments).insert(
              SalePaymentsCompanion.insert(
                uuid: _uuid.v4(),
                saleId: targetSaleId,
                bankAccountId: Value(initialBankAccountId),
                paymentDate: now,
                amountCents: initialPaymentCents,
                paymentMethod: initialPaymentMethod ?? PaymentMethod.efectivo,
                receiptImagePath: Value(initialReceiptImagePath),
                notes: Value(isInstallment ? 'Abono inicial' : 'Pago completo'),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      // Registrar cronograma de diferidos comprometidos (1..6 cuotas)
      if (normalizedPlan != null) {
        var remainingInitial = initialPaymentCents;
        for (var i = 0; i < normalizedPlan.length; i++) {
          final planItem = normalizedPlan[i];
          final applied = remainingInitial.clamp(0, planItem.amountCents);
          remainingInitial -= applied;
          final isPaid = applied >= planItem.amountCents;
          await _db.into(_db.saleInstallments).insert(
                SaleInstallmentsCompanion.insert(
                  uuid: _uuid.v4(),
                  saleId: targetSaleId,
                  installmentNumber: i + 1,
                  dueDate: planItem.dueDate.toUtc().toIso8601String(),
                  amountCents: planItem.amountCents,
                  paidCents: Value(applied),
                  status: Value(
                    isPaid
                        ? InstallmentStatus.pagado
                        : InstallmentStatus.pendiente,
                  ),
                  paidAt: Value(isPaid ? now : null),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      return targetSaleId;
    });

    // Programar o cancelar notificación local de cobro
    if (isInstallment && balanceDueCents > 0 && effectiveNextPaymentDate != null) {
      final customer = await (_db.select(
        _db.customers,
      )..where((t) => t.id.equals(customerId)))
          .getSingle();
      final cfg = await (_db.select(
        _db.businessConfigs,
      )..where((t) => t.id.equals(1)))
          .getSingleOrNull();
      await _notifications.schedulePaymentReminder(
        saleId: saleId,
        customerName: customer.name,
        balanceDueCents: balanceDueCents,
        dueDate: effectiveNextPaymentDate,
        reminderHour: cfg?.reminderHour ?? AppConstants.defaultReminderHour,
      );
    } else {
      await _notifications.cancelPaymentReminder(saleId);
    }

    // Sincronizar autocompletado de compras involucradas
    final affectedPurchases = lines.map((l) => l.purchaseId).toSet();
    for (final pid in affectedPurchases) {
      await _inventoryRepo.syncPurchaseCompletionStatus(pid);
    }

    return saleId;
  }

  /// Registra un pago completo (para una venta `PENDIENTE`) o un abono parcial
  /// (para una venta `EN_ABONOS` / con `isInstallment = true`).
  Future<void> registerPayment({
    required int saleId,
    required int amountCents,
    required String paymentMethod,
    String? receiptImagePath,
    int? bankAccountId,
    DateTime? nextPaymentDate,
    String? notes,
  }) async {
    if (amountCents <= 0) {
      throw ArgumentError('El monto del pago debe ser mayor a \$0.00.');
    }
    if (paymentMethod == PaymentMethod.transferencia &&
        (receiptImagePath == null || receiptImagePath.isEmpty)) {
      throw ArgumentError(
        'Debes adjuntar el comprobante para confirmar una transferencia.',
      );
    }

    final now = DateFormatter.nowIsoUtc();
    late int newBalance;
    late int customerId;
    late bool isInstallment;
    DateTime? resolvedNextDueDate = nextPaymentDate;

    await _db.transaction(() async {
      final sale = await (_db.select(
        _db.sales,
      )..where((t) => t.id.equals(saleId)))
          .getSingle();
      if (sale.status == SaleStatus.cancelada ||
          sale.status == SaleStatus.efectiva) {
        throw StateError('Esta venta ya está cerrada o anulada.');
      }
      if (amountCents > sale.balanceDueCents) {
        throw ArgumentError(
          'El monto excede el saldo pendiente (${sale.balanceDueCents / 100}).',
        );
      }
      if (!sale.isInstallment && amountCents != sale.balanceDueCents) {
        throw ArgumentError(
          'Esta venta no permite abonos parciales; el pago debe cubrir el 100%.',
        );
      }

      newBalance = sale.balanceDueCents - amountCents;
      customerId = sale.customerId;
      isInstallment = sale.isInstallment;

      final existingInstallments = await (_db.select(_db.saleInstallments)
            ..where((t) => t.saleId.equals(saleId))
            ..orderBy([(t) => OrderingTerm.asc(t.installmentNumber)]))
          .get();

      if (isInstallment &&
          newBalance > 0 &&
          resolvedNextDueDate == null &&
          existingInstallments.isEmpty) {
        throw ArgumentError(
          'Indica la próxima fecha de cobro mientras exista saldo pendiente.',
        );
      }

      await _db.into(_db.salePayments).insert(
            SalePaymentsCompanion.insert(
              uuid: _uuid.v4(),
              saleId: saleId,
              bankAccountId: Value(bankAccountId),
              paymentDate: now,
              amountCents: amountCents,
              paymentMethod: paymentMethod,
              receiptImagePath: Value(receiptImagePath),
              notes: Value(_nullIfBlank(notes)),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Aplicar el monto cobrado sobre el cronograma de diferidos (si existe)
      if (existingInstallments.isNotEmpty) {
        var remainingToApply = amountCents;
        DateTime? nextPendingFromPlan;
        for (final inst in existingInstallments) {
          if (inst.status == InstallmentStatus.pagado) continue;
          final pendingInInst =
              (inst.amountCents - inst.paidCents).clamp(0, inst.amountCents);
          final applied = remainingToApply.clamp(0, pendingInInst);
          remainingToApply -= applied;
          final newPaid = inst.paidCents + applied;
          final isInstPaid = newPaid >= inst.amountCents;

          if (applied > 0) {
            await (_db.update(_db.saleInstallments)
                  ..where((t) => t.id.equals(inst.id)))
                .write(
              SaleInstallmentsCompanion(
                paidCents: Value(newPaid),
                status: Value(
                  isInstPaid
                      ? InstallmentStatus.pagado
                      : InstallmentStatus.pendiente,
                ),
                paidAt: Value(isInstPaid ? now : null),
                updatedAt: Value(now),
              ),
            );
          }
          if (!isInstPaid && nextPendingFromPlan == null) {
            nextPendingFromPlan = DateTime.tryParse(inst.dueDate)?.toLocal();
          }
        }
        if (nextPendingFromPlan != null) {
          resolvedNextDueDate = nextPendingFromPlan;
        }
      }

      final allPays = await (_db.select(_db.salePayments)
            ..where((t) => t.saleId.equals(saleId) & t.isDeleted.equals(false)))
          .get();
      final totalPaid = allPays.fold<int>(0, (s, p) => s + p.amountCents);
      final methods = allPays.map((p) => p.paymentMethod).toSet();
      final summary = methods.length > 1
          ? PaymentMethod.mixto
          : (methods.isEmpty ? PaymentMethod.porDefinir : methods.first);

      final isComplete = totalPaid >= sale.grandTotalCents;
      await (_db.update(_db.sales)..where((t) => t.id.equals(saleId))).write(
        SalesCompanion(
          paidAmountCents: Value(totalPaid),
          balanceDueCents: Value(
            (sale.grandTotalCents - totalPaid).clamp(0, sale.grandTotalCents),
          ),
          paymentMethodSummary: Value(summary),
          status: Value(
            isComplete ? SaleStatus.efectiva : SaleStatus.enAbonos,
          ),
          nextPaymentDate: Value(
            isComplete
                ? null
                : (resolvedNextDueDate?.toUtc().toIso8601String() ??
                    sale.nextPaymentDate),
          ),
          confirmedAt: Value(isComplete ? now : sale.confirmedAt),
          updatedAt: Value(now),
        ),
      );
    });

    if (newBalance == 0) {
      await _notifications.cancelPaymentReminder(saleId);
      final items = await (_db.select(
        _db.saleItems,
      )..where((t) => t.saleId.equals(saleId)))
          .get();
      for (final pid in items.map((i) => i.purchaseId).toSet()) {
        await _inventoryRepo.syncPurchaseCompletionStatus(pid);
      }
    } else if (isInstallment && resolvedNextDueDate != null) {
      final customer = await (_db.select(
        _db.customers,
      )..where((t) => t.id.equals(customerId)))
          .getSingle();
      final cfg = await (_db.select(
        _db.businessConfigs,
      )..where((t) => t.id.equals(1)))
          .getSingleOrNull();
      await _notifications.schedulePaymentReminder(
        saleId: saleId,
        customerName: customer.name,
        balanceDueCents: newBalance,
        dueDate: resolvedNextDueDate!,
        reminderHour: cfg?.reminderHour ?? AppConstants.defaultReminderHour,
      );
    }
  }

  /// Permite reemplazar la foto de comprobante en caso de error sin anular la venta.
  Future<void> replacePaymentReceipt({
    required int paymentId,
    required String newReceiptPath,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.salePayments)..where((t) => t.id.equals(paymentId)))
        .write(
      SalePaymentsCompanion(
        receiptImagePath: Value(newReceiptPath),
        updatedAt: Value(now),
      ),
    );
  }

  /// Actualiza el Estado de Entrega independientemente del pago (`POR_ENTREGAR` ↔ `ENTREGADO`).
  Future<void> updateDeliveryStatus({
    required int saleId,
    required String deliveryStatus,
  }) async {
    if (!DeliveryStatus.all.contains(deliveryStatus)) {
      throw ArgumentError('Estado de entrega inválido.');
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.sales)..where((t) => t.id.equals(saleId))).write(
      SalesCompanion(
        deliveryStatus: Value(deliveryStatus),
        deliveredAt:
            Value(deliveryStatus == DeliveryStatus.entregado ? now : null),
        updatedAt: Value(now),
      ),
    );
  }

  /// Anula la venta (en cualquier estado activo), anula sus pagos en `sale_payments`,
  /// devuelve el stock automáticamente y cancela recordatorios de cobro.
  /// Devuelve el monto total (en centavos) que ya había sido abonado/cobrado.
  Future<int> cancelSale({
    required int saleId,
    String? reason,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    var previouslyPaidCents = 0;

    await _db.transaction(() async {
      final sale = await (_db.select(
        _db.sales,
      )..where((t) => t.id.equals(saleId)))
          .getSingle();
      if (sale.status == SaleStatus.cancelada) return;
      previouslyPaidCents = sale.paidAmountCents;

      await (_db.update(_db.salePayments)
            ..where((t) => t.saleId.equals(saleId) & t.isDeleted.equals(false)))
          .write(
        SalePaymentsCompanion(
          isDeleted: const Value(true),
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      await (_db.update(_db.sales)..where((t) => t.id.equals(saleId))).write(
        SalesCompanion(
          status: const Value(SaleStatus.cancelada),
          cancellationReason: Value(_nullIfBlank(reason)),
          cancelledAt: Value(now),
          nextPaymentDate: const Value(null),
          updatedAt: Value(now),
        ),
      );
    });

    await _notifications.cancelPaymentReminder(saleId);
    final items = await (_db.select(
      _db.saleItems,
    )..where((t) => t.saleId.equals(saleId)))
        .get();
    for (final pid in items.map((i) => i.purchaseId).toSet()) {
      await _inventoryRepo.syncPurchaseCompletionStatus(pid);
    }
    return previouslyPaidCents;
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
