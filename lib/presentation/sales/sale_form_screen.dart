import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/money_math.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/inventory_models.dart';
import '../../domain/models/sales_models.dart';

/// Pantalla de Registro / Edición de Venta Multi-Compra (solo editable en `PENDIENTE`).
class SaleFormScreen extends ConsumerStatefulWidget {
  const SaleFormScreen({super.key, this.editingSale});

  final SaleWithDetails? editingSale;

  @override
  ConsumerState<SaleFormScreen> createState() => _SaleFormScreenState();
}

class _SaleFormScreenState extends ConsumerState<SaleFormScreen> {
  final _searchCtrl = TextEditingController();
  final _discountCtrl = TextEditingController();
  final _shippingCtrl = TextEditingController();
  final _initialPayCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _picker = ImagePicker();

  final List<CartLineInput> _cart = [];
  final List<_InstallmentDraft> _installments = [];
  int? _customerId;
  String _orderDiscountType = OrderDiscountType.none;
  bool _isInstallment = false;
  DateTime? _nextPaymentDate;
  bool _registerImmediatePayment = false;
  String _paymentMethod = PaymentMethod.efectivo;
  int? _bankAccountId;
  Uint8List? _receiptBytes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final editing = widget.editingSale;
    if (editing != null) {
      final s = editing.sale;
      _customerId = s.customerId;
      _orderDiscountType = s.orderDiscountType;
      if (s.orderDiscountValue > 0) {
        _discountCtrl.text = s.orderDiscountValue.toStringAsFixed(2);
      }
      if (s.shippingFeeCents > 0) {
        _shippingCtrl.text = (s.shippingFeeCents / 100).toStringAsFixed(2);
      }
      _isInstallment = s.isInstallment;
      if (s.nextPaymentDate != null) {
        _nextPaymentDate = DateTime.tryParse(s.nextPaymentDate!)?.toLocal();
      }
      if (editing.installments.isNotEmpty) {
        for (final inst in editing.installments) {
          _installments.add(
            _InstallmentDraft(
              dueDate:
                  DateTime.tryParse(inst.dueDate)?.toLocal() ?? DateTime.now(),
              amountCtrl: TextEditingController(
                text: (inst.amountCents / 100).toStringAsFixed(2),
              ),
            ),
          );
        }
      }
      _notesCtrl.text = s.notes ?? '';
      _hydrateEditingCart(editing);
    }
  }

  Future<void> _hydrateEditingCart(SaleWithDetails editing) async {
    final allStock =
        await ref.read(inventoryRepositoryProvider).getProductsWithStock();
    final map = {for (final p in allStock) p.product.id: p};
    if (!mounted) return;
    setState(() {
      _cart.clear();
      for (final detail in editing.items) {
        final it = detail.item;
        final stock = map[it.productId];
        _cart.add(
          CartLineInput(
            productId: it.productId,
            purchaseId: it.purchaseId,
            productName: detail.productName,
            purchaseName: detail.purchaseName,
            purchaseAllowsPartialPayments:
                stock?.purchaseAllowsPartialPayments ?? false,
            unitCostCents: it.unitCostSnapshotCents,
            originalUnitPriceCents: it.originalUnitPriceCents,
            finalUnitPriceCents: it.finalUnitPriceCents,
            quantity: it.quantity,
            maxAvailableQty: (stock?.availableQty ?? 0) + it.quantity,
            itemDiscountCents: it.itemDiscountCents,
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _discountCtrl.dispose();
    _shippingCtrl.dispose();
    _initialPayCtrl.dispose();
    _notesCtrl.dispose();
    for (final inst in _installments) {
      inst.amountCtrl.dispose();
    }
    super.dispose();
  }

  int get _installmentsSumCents => _installments.fold<int>(
        0,
        (sum, d) => sum + (CurrencyFormatter.parseToCents(d.amountCtrl.text) ?? 0),
      );

  int get _installmentsDiffCents => _grandTotalCents - _installmentsSumCents;

  void _ensureDefaultInstallments() {
    if (_installments.isNotEmpty) return;
    final now = DateTime.now();
    _installments.addAll([
      _InstallmentDraft(
        dueDate: DateTime(now.year, now.month, now.day).add(const Duration(days: 15)),
        amountCtrl: TextEditingController(),
      ),
      _InstallmentDraft(
        dueDate: DateTime(now.year, now.month, now.day).add(const Duration(days: 30)),
        amountCtrl: TextEditingController(),
      ),
    ]);
    _splitInstallmentsEqually();
  }

  void _splitInstallmentsEqually() {
    if (_installments.isEmpty) return;
    final count = _installments.length;
    final total = _grandTotalCents;
    final base = total ~/ count;
    final remainder = total % count;
    for (var i = 0; i < count; i++) {
      final cents = base + (i < remainder ? 1 : 0);
      _installments[i].amountCtrl.text = (cents / 100).toStringAsFixed(2);
    }
  }

  void _addInstallmentRow() {
    if (_installments.length >= AppConstants.maxInstallments) return;
    setState(() {
      final baseDate = _installments.isEmpty
          ? DateTime.now()
          : _installments.last.dueDate;
      final remaining = _installmentsDiffCents > 0 ? _installmentsDiffCents : 0;
      _installments.add(
        _InstallmentDraft(
          dueDate: baseDate.add(const Duration(days: 15)),
          amountCtrl: TextEditingController(
            text: remaining > 0 ? (remaining / 100).toStringAsFixed(2) : '',
          ),
        ),
      );
      if (remaining == 0 && _grandTotalCents > 0) {
        _splitInstallmentsEqually();
      }
    });
  }

  void _removeInstallmentRow(int index) {
    if (_installments.length <= 1) return;
    setState(() {
      _installments[index].amountCtrl.dispose();
      _installments.removeAt(index);
    });
  }

  Future<void> _pickInstallmentDate(int index) async {
    final current = _installments[index].dueDate;
    final today = DateTime.now();
    final first = DateTime(today.year, today.month, today.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(first) ? first : current,
      firstDate: first,
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _installments[index].dueDate = picked);
    }
  }

  bool get _allCartItemsAllowInstallments =>
      _cart.isNotEmpty && _cart.every((l) => l.purchaseAllowsPartialPayments);

  int get _productsSubtotalCents =>
      _cart.fold<int>(0, (s, l) => s + l.grossLineCents);

  int get _itemDiscountsCents =>
      _cart.fold<int>(0, (s, l) => s + l.itemDiscountCents);

  int get _orderDiscountCents {
    final base = _cart.fold<int>(0, (s, l) => s + l.afterItemDiscountCents);
    final raw = double.tryParse(
          _discountCtrl.text.trim().replaceAll(',', '.'),
        ) ??
        0;
    if (raw <= 0 || base <= 0) return 0;
    if (_orderDiscountType == OrderDiscountType.fixed) {
      return (raw * 100).round().clamp(0, base);
    }
    if (_orderDiscountType == OrderDiscountType.percent) {
      return MoneyMath.percentDiscountCents(base, raw);
    }
    return 0;
  }

  int get _totalDiscountCents => _itemDiscountsCents + _orderDiscountCents;

  int get _productsNetTotalCents =>
      (_productsSubtotalCents - _totalDiscountCents)
          .clamp(0, _productsSubtotalCents);

  int get _shippingFeeCents =>
      CurrencyFormatter.parseToCents(_shippingCtrl.text) ?? 0;

  int get _grandTotalCents => _productsNetTotalCents + _shippingFeeCents;

  void _addProductToCart(ProductWithStock p) {
    final existingIdx = _cart.indexWhere((c) => c.productId == p.product.id);
    setState(() {
      if (existingIdx >= 0) {
        final cur = _cart[existingIdx];
        if (cur.quantity < cur.maxAvailableQty) {
          _cart[existingIdx] = cur.copyWith(quantity: cur.quantity + 1);
        }
      } else {
        final originalEditingQty = widget.editingSale?.items
                .where((it) => it.item.productId == p.product.id)
                .fold<int>(0, (sum, it) => sum + it.item.quantity) ??
            0;
        _cart.add(
          CartLineInput(
            productId: p.product.id,
            purchaseId: p.product.purchaseId,
            productName: p.product.name,
            purchaseName: p.purchaseName,
            purchaseAllowsPartialPayments: p.purchaseAllowsPartialPayments,
            unitCostCents: p.product.costPriceCents,
            originalUnitPriceCents: p.product.salePriceCents,
            finalUnitPriceCents: p.product.salePriceCents,
            quantity: 1,
            maxAvailableQty: p.availableQty + originalEditingQty,
          ),
        );
      }
      if (!_allCartItemsAllowInstallments) {
        _isInstallment = false;
      }
    });
  }

  Future<void> _editCartLinePrice(int index) async {
    final line = _cart[index];
    final priceCtrl = TextEditingController(
      text: (line.finalUnitPriceCents / 100).toStringAsFixed(2),
    );
    final discCtrl = TextEditingController(
      text: line.itemDiscountCents > 0
          ? (line.itemDiscountCents / 100).toStringAsFixed(2)
          : '',
    );

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Ajustar precio · ${line.productName}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: priceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Precio unitario (USD)',
                helperText:
                    'Costo: ${CurrencyFormatter.formatCents(line.unitCostCents)} · Base: ${CurrencyFormatter.formatCents(line.originalUnitPriceCents)}',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: discCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Descuento adicional en este ítem (USD)',
                hintText: '0.00',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final newPrice = CurrencyFormatter.parseToCents(priceCtrl.text);
              final newDisc = discCtrl.text.trim().isEmpty
                  ? 0
                  : (CurrencyFormatter.parseToCents(discCtrl.text) ?? 0);
              if (newPrice == null || newPrice < 0 || newDisc < 0) return;
              setState(() {
                _cart[index] = line.copyWith(
                  finalUnitPriceCents: newPrice,
                  itemDiscountCents: newDisc,
                );
              });
              Navigator.of(ctx).pop();
            },
            child: const Text('Aplicar'),
          ),
        ],
      ),
    );
  }

  Future<void> _createQuickCustomer() async {
    final cfg = ref.read(businessConfigStreamProvider).asData?.value;
    final defaultCode = cfg?.phoneCountryCode ?? '+593';
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addrCtrl = TextEditingController();

    final newId = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cliente rápido'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration:
                    const InputDecoration(labelText: 'Nombre del cliente *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'WhatsApp ($defaultCode, opcional)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: addrCtrl,
                decoration: const InputDecoration(
                  labelText: 'Dirección (opcional)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              final id = await ref.read(adminRepositoryProvider).saveCustomer(
                    name: nameCtrl.text,
                    phoneCountryCode: defaultCode,
                    phoneNumber: phoneCtrl.text,
                    address: addrCtrl.text,
                  );
              if (ctx.mounted) Navigator.of(ctx).pop(id);
            },
            child: const Text('Crear'),
          ),
        ],
      ),
    );
    if (newId != null && mounted) {
      setState(() => _customerId = newId);
    }
  }

  Future<void> _pickReceipt() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final raw = await picked.readAsBytes();
    setState(() => _receiptBytes = MediaStorageService.compressImageBytes(raw));
  }

  Future<void> _submit() async {
    if (_cart.isEmpty) {
      _showMsg('Agrega al menos un producto al carrito.');
      return;
    }
    if (_customerId == null) {
      _showMsg('Selecciona o crea un cliente para esta venta.');
      return;
    }

    List<InstallmentPlanInput>? installmentPlan;
    if (_isInstallment) {
      if (_installments.isEmpty ||
          _installments.length > AppConstants.maxInstallments) {
        _showMsg(
          'Agrega entre 1 y ${AppConstants.maxInstallments} diferidos con su fecha y monto.',
        );
        return;
      }
      installmentPlan = <InstallmentPlanInput>[];
      var sumPlan = 0;
      for (var i = 0; i < _installments.length; i++) {
        final cents =
            CurrencyFormatter.parseToCents(_installments[i].amountCtrl.text);
        if (cents == null || cents <= 0) {
          _showMsg('Ingresa un monto mayor a \$0.00 en el diferido #${i + 1}.');
          return;
        }
        sumPlan += cents;
        installmentPlan.add(
          InstallmentPlanInput(
            dueDate: _installments[i].dueDate,
            amountCents: cents,
          ),
        );
      }
      if (sumPlan != _grandTotalCents) {
        _showMsg(
          'La suma de todos los diferidos (${CurrencyFormatter.formatCents(sumPlan)}) '
          'debe ser exactamente igual al total de la venta (${CurrencyFormatter.formatCents(_grandTotalCents)}).',
        );
        return;
      }
    }

    int payCents = 0;
    if (_registerImmediatePayment) {
      if (_isInstallment) {
        payCents = CurrencyFormatter.parseToCents(_initialPayCtrl.text) ?? 0;
        if (payCents <= 0) {
          _showMsg('Ingresa un monto de abono inicial mayor a \$0.00.');
          return;
        }
        if (payCents > _grandTotalCents) {
          _showMsg('El abono inicial no puede superar el total a pagar.');
          return;
        }
      } else {
        payCents = _grandTotalCents;
      }
    }

    if (payCents > 0 &&
        _paymentMethod == PaymentMethod.transferencia &&
        _receiptBytes == null) {
      _showMsg('Adjunta la foto del comprobante de transferencia.');
      return;
    }

    setState(() => _saving = true);
    try {
      String? receiptPath;
      if (_receiptBytes != null && payCents > 0) {
        receiptPath = await ref.read(mediaStorageProvider).saveCompressedImage(
              rawBytes: _receiptBytes!,
              folder: MediaFolder.receipts,
            );
      }

      final orderDiscVal = double.tryParse(
            _discountCtrl.text.trim().replaceAll(',', '.'),
          ) ??
          0;

      final saleId = await ref.read(salesRepositoryProvider).saveSale(
            editingSaleId: widget.editingSale?.sale.id,
            customerId: _customerId!,
            lines: _cart,
            orderDiscountType: _orderDiscountType,
            orderDiscountValue: orderDiscVal,
            shippingFeeCents: _shippingFeeCents,
            isInstallment: _isInstallment,
            nextPaymentDate: installmentPlan?.first.dueDate ?? _nextPaymentDate,
            installmentPlan: installmentPlan,
            initialPaymentMethod: payCents > 0 ? _paymentMethod : null,
            initialPaymentCents: payCents,
            initialReceiptImagePath: receiptPath,
            initialBankAccountId:
                _paymentMethod == PaymentMethod.transferencia
                    ? _bankAccountId
                    : null,
            notes: _notesCtrl.text,
          );
      ref.read(dataRevisionProvider.notifier).bump();
      // Alerta automática silenciosa al dueño por Telegram (si está habilitado)
      final salesRepo = ref.read(salesRepositoryProvider);
      final tgSvc = ref.read(telegramServiceProvider);
      final isEdit = widget.editingSale != null;
      unawaited(
        salesRepo.getSaleDetail(saleId).then((detail) {
          if (detail != null) {
            return tgSvc.notifySaleEventSilently(
              eventTitle: isEdit ? 'Venta actualizada' : 'Nueva venta registrada',
              detail: detail,
            );
          }
          return null;
        }),
      );
      if (mounted) Navigator.of(context).pop(saleId);
    } catch (e) {
      _showMsg(
        e
            .toString()
            .replaceFirst('Bad state: ', '')
            .replaceFirst('Invalid argument(s): ', ''),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(availableEnabledProductsProvider);
    final customers =
        ref.watch(activeCustomersProvider).asData?.value ?? const [];
    final banks =
        ref.watch(activeBankAccountsProvider).asData?.value ?? const [];
    final isExpanded = Responsive.isExpanded(context);
    final scheme = Theme.of(context).colorScheme;

    final query = _searchCtrl.text.trim().toLowerCase();
    final availableProducts = (productsAsync.asData?.value ?? const [])
        .where((p) {
          if (query.isEmpty) return true;
          return p.product.name.toLowerCase().contains(query) ||
              p.purchaseName.toLowerCase().contains(query) ||
              p.categoryName.toLowerCase().contains(query) ||
              (p.product.size ?? '').toLowerCase().contains(query) ||
              (p.product.color ?? '').toLowerCase().contains(query);
        })
        .toList();

    final productPicker = Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Buscador rápido (todo el stock habilitado)',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _searchCtrl,
              decoration: const InputDecoration(
                hintText: 'Buscar por nombre, stock, categoría, talla...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: isExpanded ? 460 : 210),
              child: availableProducts.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'No hay productos disponibles con ese filtro.',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      ),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      itemCount: availableProducts.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, idx) {
                        final p = availableProducts[idx];
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            p.product.name,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${p.purchaseName} · Disp: ${p.availableQty}'
                            '${p.purchaseAllowsPartialPayments ? ' · Abonos' : ''}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                CurrencyFormatter.formatCents(
                                  p.product.salePriceCents,
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: scheme.primary,
                                ),
                              ),
                              IconButton(
                                onPressed: () => _addProductToCart(p),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                          onTap: () => _addProductToCart(p),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );

    final cartAndCheckout = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Cliente
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: ValueKey('cust_${_customerId}_${customers.length}'),
                    initialValue: customers.any((c) => c.id == _customerId)
                        ? _customerId
                        : null,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Cliente *',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                    items: [
                      for (final c in customers)
                        DropdownMenuItem(value: c.id, child: Text(c.name)),
                    ],
                    onChanged: (v) => setState(() => _customerId = v),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonalIcon(
                  onPressed: _createQuickCustomer,
                  icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                  label: const Text('Nuevo'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Carrito
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Carrito (${_cart.length} producto(s))',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                if (_cart.isEmpty)
                  Text(
                    'Selecciona productos desde el buscador.',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  )
                else
                  for (var i = 0; i < _cart.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _cart[i].productName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${_cart[i].purchaseName} · ${CurrencyFormatter.formatCents(_cart[i].finalUnitPriceCents)} c/u',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Negociar precio / descuento',
                                onPressed: () => _editCartLinePrice(i),
                                icon: const Icon(Icons.edit_outlined, size: 18),
                              ),
                              IconButton(
                                onPressed: () => setState(() {
                                  final cur = _cart[i];
                                  if (cur.quantity > 1) {
                                    _cart[i] =
                                        cur.copyWith(quantity: cur.quantity - 1);
                                  } else {
                                    _cart.removeAt(i);
                                  }
                                  if (!_allCartItemsAllowInstallments) {
                                    _isInstallment = false;
                                  }
                                }),
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  size: 20,
                                ),
                              ),
                              Text(
                                '${_cart[i].quantity}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              IconButton(
                                onPressed: _cart[i].quantity <
                                        _cart[i].maxAvailableQty
                                    ? () => setState(() {
                                          _cart[i] = _cart[i].copyWith(
                                            quantity: _cart[i].quantity + 1,
                                          );
                                        })
                                    : null,
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          if (_cart[i].isBelowCost)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.errorContainer,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    size: 16,
                                    color: scheme.onErrorContainer,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Advertencia: vendiendo bajo el costo (pérdida estimada: ${CurrencyFormatter.formatCents(_cart[i].estimatedLossCents)})',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: scheme.onErrorContainer,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Descuentos + Envío separado + Desglose
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _orderDiscountType,
                        isExpanded: true,
                        decoration:
                            const InputDecoration(labelText: 'Desc. global'),
                        items: const [
                          DropdownMenuItem(
                            value: OrderDiscountType.none,
                            child: Text('Sin descuento'),
                          ),
                          DropdownMenuItem(
                            value: OrderDiscountType.fixed,
                            child: Text('Monto (\$)'),
                          ),
                          DropdownMenuItem(
                            value: OrderDiscountType.percent,
                            child: Text('Porcentaje (%)'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            setState(() => _orderDiscountType = v);
                          }
                        },
                      ),
                    ),
                    if (_orderDiscountType != OrderDiscountType.none) ...[
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 110,
                        child: TextField(
                          controller: _discountCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText:
                                _orderDiscountType == OrderDiscountType.percent
                                    ? '%'
                                    : 'USD',
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _shippingCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Valor de envío a domicilio (adicional, aparte)',
                    hintText: '0.00',
                    prefixIcon: Icon(Icons.delivery_dining_outlined),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                _BreakdownRow(
                  label: 'Subtotal productos',
                  value: CurrencyFormatter.formatCents(_productsSubtotalCents),
                ),
                if (_totalDiscountCents > 0)
                  _BreakdownRow(
                    label: 'Descuentos',
                    value: '-${CurrencyFormatter.formatCents(_totalDiscountCents)}',
                  ),
                _BreakdownRow(
                  label: 'Subtotal neto productos',
                  value: CurrencyFormatter.formatCents(_productsNetTotalCents),
                  bold: true,
                ),
                _BreakdownRow(
                  label: 'Envío a domicilio (adicional)',
                  value: CurrencyFormatter.formatCents(_shippingFeeCents),
                ),
                const Divider(),
                _BreakdownRow(
                  label: 'TOTAL A PAGAR',
                  value: CurrencyFormatter.formatCents(_grandTotalCents),
                  bold: true,
                  highlight: true,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Abonos Parciales + Pago Inicial
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Pago por partes / Diferidos'),
                  subtitle: Text(
                    _cart.isEmpty
                        ? 'Agrega productos para verificar si el stock permite abonos'
                        : (_allCartItemsAllowInstallments
                            ? 'Habilitado · Programa hasta ${AppConstants.maxInstallments} diferidos (fecha y monto exacto)'
                            : 'No disponible: al menos un producto pertenece a un stock sin abonos'),
                  ),
                  value: _isInstallment,
                  onChanged: _allCartItemsAllowInstallments
                      ? (v) => setState(() {
                            _isInstallment = v;
                            if (v) _ensureDefaultInstallments();
                          })
                      : null,
                ),
                if (_isInstallment) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Cronograma de diferidos (${_installments.length}/${AppConstants.maxInstallments})',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _grandTotalCents > 0
                            ? () => setState(_splitInstallmentsEqually)
                            : null,
                        icon: const Icon(Icons.balance_outlined, size: 17),
                        label: const Text('Dividir igual'),
                      ),
                      const SizedBox(width: 4),
                      FilledButton.tonalIcon(
                        onPressed:
                            _installments.length < AppConstants.maxInstallments
                                ? _addInstallmentRow
                                : null,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Diferido'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _installments.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 5,
                            child: OutlinedButton.icon(
                              onPressed: () => _pickInstallmentDate(i),
                              icon: const Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                              ),
                              label: Text(
                                DateFormatter.formatDate(
                                  _installments[i].dueDate,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 4,
                            child: TextField(
                              controller: _installments[i].amountCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: const InputDecoration(
                                labelText: 'Monto \$',
                                isDense: true,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          if (_installments.length > 1)
                            IconButton(
                              tooltip: 'Quitar diferido',
                              onPressed: () => _removeInstallmentRow(i),
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                size: 20,
                                color: scheme.error,
                              ),
                            ),
                        ],
                      ),
                    ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _installmentsDiffCents == 0 && _grandTotalCents > 0
                          ? scheme.tertiaryContainer.withValues(alpha: 0.7)
                          : scheme.errorContainer.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _installmentsDiffCents == 0 && _grandTotalCents > 0
                              ? Icons.check_circle_outline_rounded
                              : Icons.error_outline_rounded,
                          size: 18,
                          color: _installmentsDiffCents == 0 &&
                                  _grandTotalCents > 0
                              ? scheme.onTertiaryContainer
                              : scheme.onErrorContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _installmentsDiffCents == 0 && _grandTotalCents > 0
                                ? 'Cuadra exacto: ${CurrencyFormatter.formatCents(_installmentsSumCents)} de ${CurrencyFormatter.formatCents(_grandTotalCents)}'
                                : _installmentsDiffCents > 0
                                    ? 'Faltan ${CurrencyFormatter.formatCents(_installmentsDiffCents)} para completar el total (${CurrencyFormatter.formatCents(_grandTotalCents)})'
                                    : 'Sobran ${CurrencyFormatter.formatCents(_installmentsDiffCents.abs())} respecto al total (${CurrencyFormatter.formatCents(_grandTotalCents)})',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: _installmentsDiffCents == 0 &&
                                      _grandTotalCents > 0
                                  ? scheme.onTertiaryContainer
                                  : scheme.onErrorContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    _isInstallment
                        ? 'Registrar abono inicial ahora'
                        : 'Confirmar pago completo ahora (Efectiva)',
                  ),
                  subtitle: const Text(
                    'Si queda apagado, se guarda como PENDIENTE reservando stock',
                  ),
                  value: _registerImmediatePayment,
                  onChanged: (v) => setState(() {
                    _registerImmediatePayment = v;
                    if (v &&
                        _isInstallment &&
                        _initialPayCtrl.text.trim().isEmpty &&
                        _installments.isNotEmpty) {
                      _initialPayCtrl.text = _installments.first.amountCtrl.text;
                    }
                  }),
                ),
                if (_registerImmediatePayment) ...[
                  if (_isInstallment) ...[
                    TextField(
                      controller: _initialPayCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Monto de abono inicial (USD)',
                        hintText: '0.00',
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(
                        value: PaymentMethod.efectivo,
                        label: Text('Efectivo'),
                        icon: Icon(Icons.payments_outlined),
                      ),
                      ButtonSegment(
                        value: PaymentMethod.transferencia,
                        label: Text('Transferencia'),
                        icon: Icon(Icons.account_balance_outlined),
                      ),
                    ],
                    selected: {_paymentMethod},
                    onSelectionChanged: (s) =>
                        setState(() => _paymentMethod = s.first),
                  ),
                  if (_paymentMethod == PaymentMethod.transferencia) ...[
                    const SizedBox(height: 10),
                    if (banks.isNotEmpty)
                      DropdownButtonFormField<int?>(
                        initialValue: _bankAccountId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Cuenta destino (opcional)',
                        ),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Sin especificar'),
                          ),
                          for (final b in banks)
                            DropdownMenuItem<int?>(
                              value: b.id,
                              child: Text('${b.bankName} · ${b.accountNumber}'),
                            ),
                        ],
                        onChanged: (v) => setState(() => _bankAccountId = v),
                      ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: _pickReceipt,
                      icon: const Icon(Icons.upload_file_rounded),
                      label: Text(
                        _receiptBytes == null
                            ? 'Subir foto de comprobante *'
                            : 'Comprobante cargado ✓ (toca para cambiar)',
                      ),
                    ),
                  ],
                ],
                const SizedBox(height: 10),
                TextField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas del pedido (opcional)',
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: _saving ? null : _submit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: Text(
                    _saving
                        ? 'Guardando...'
                        : (widget.editingSale == null
                            ? 'Guardar Venta'
                            : 'Actualizar Venta Pendiente'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.editingSale == null
              ? 'Nueva Venta'
              : 'Editar ${widget.editingSale!.sale.saleCode}',
        ),
      ),
      body: SafeArea(
        child: isExpanded
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: productPicker,
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(0, 16, 16, 24),
                      child: cartAndCheckout,
                    ),
                  ),
                ],
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    productPicker,
                    const SizedBox(height: 12),
                    cartAndCheckout,
                  ],
                ),
              ),
      ),
    );
  }
}

class _InstallmentDraft {
  _InstallmentDraft({
    required this.dueDate,
    required this.amountCtrl,
  });

  DateTime dueDate;
  final TextEditingController amountCtrl;
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool bold;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      fontSize: highlight ? 16 : 13.5,
      color: highlight ? scheme.primary : null,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}
