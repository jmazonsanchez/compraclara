import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

/// Diálogo / formulario para crear o editar una Compra (lote de mercadería).
Future<int?> showPurchaseFormDialog(
  BuildContext context,
  WidgetRef ref, {
  PurchaseRow? existing,
}) {
  return showDialog<int>(
    context: context,
    builder: (_) => _PurchaseFormDialog(existing: existing),
  );
}

class _PurchaseFormDialog extends ConsumerStatefulWidget {
  const _PurchaseFormDialog({this.existing});

  final PurchaseRow? existing;

  @override
  ConsumerState<_PurchaseFormDialog> createState() =>
      _PurchaseFormDialogState();
}

class _PurchaseFormDialogState extends ConsumerState<_PurchaseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _expensesCtrl = TextEditingController();
  final _expensesNoteCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime _purchaseDate = DateTime.now();
  int? _categoryId;
  int _nextSeq = 1;
  bool _allowsPartialPayments = false;
  bool _nameEditedManually = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _nameCtrl.text = e.name;
      _nameEditedManually = true;
      _categoryId = e.categoryId;
      _nextSeq = e.sequenceNumber;
      _purchaseDate = DateTime.tryParse(e.purchaseDate)?.toLocal() ?? DateTime.now();
      _allowsPartialPayments = e.allowsPartialPayments;
      if (e.additionalExpensesCents > 0) {
        _expensesCtrl.text = (e.additionalExpensesCents / 100).toStringAsFixed(2);
      }
      _expensesNoteCtrl.text = e.additionalExpensesNote ?? '';
      _notesCtrl.text = e.notes ?? '';
    } else {
      _loadNextSequence();
    }
  }

  Future<void> _loadNextSequence() async {
    final seq = await ref.read(inventoryRepositoryProvider).getNextPurchaseSequence();
    if (!mounted) return;
    setState(() {
      _nextSeq = seq;
      _rebuildAutoName();
    });
  }

  void _rebuildAutoName() {
    if (_nameEditedManually) return;
    final cats = ref.read(activeCategoriesProvider).asData?.value ?? const [];
    if (cats.isEmpty) return;
    _categoryId ??= cats.first.id;
    final cat = cats.firstWhere(
      (c) => c.id == _categoryId,
      orElse: () => cats.first,
    );
    _nameCtrl.text = DateFormatter.buildPurchaseName(
      sequenceNumber: _nextSeq,
      categoryName: cat.name,
      date: _purchaseDate,
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _expensesCtrl.dispose();
    _expensesNoteCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      _purchaseDate = picked;
      _rebuildAutoName();
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_categoryId == null) return;
    setState(() => _saving = true);
    try {
      final expCents = _expensesCtrl.text.trim().isEmpty
          ? 0
          : (CurrencyFormatter.parseToCents(_expensesCtrl.text) ?? 0);
      final id = await ref.read(inventoryRepositoryProvider).savePurchase(
            id: widget.existing?.id,
            categoryId: _categoryId!,
            name: _nameCtrl.text.trim(),
            purchaseDate: _purchaseDate,
            allowsPartialPayments: _allowsPartialPayments,
            additionalExpensesCents: expCents,
            additionalExpensesNote: _expensesNoteCtrl.text,
            notes: _notesCtrl.text,
          );
      ref.read(dataRevisionProvider.notifier).bump();
      if (mounted) Navigator.of(context).pop(id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar ingreso de stock: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        ref.watch(activeCategoriesProvider).asData?.value ?? const [];
    if (_categoryId == null && categories.isNotEmpty) {
      _categoryId = categories.first.id;
      if (!_nameEditedManually) _rebuildAutoName();
    }

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? 'Nuevo Ingreso de Stock'
            : 'Editar Ingreso de Stock',
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: _categoryId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Categoría del stock *',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: [
                    for (final c in categories)
                      DropdownMenuItem(value: c.id, child: Text(c.name)),
                  ],
                  onChanged: (val) {
                    setState(() {
                      _categoryId = val;
                      _rebuildAutoName();
                    });
                  },
                  validator: (v) =>
                      v == null ? 'Selecciona una categoría' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del ingreso de stock *',
                    hintText: 'STOCK 1 - BLUSAS [dd-mm-AAAA]',
                    prefixIcon: Icon(Icons.inventory_2_outlined),
                  ),
                  onChanged: (_) => _nameEditedManually = true,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today_outlined, size: 18),
                  label: Text(
                    'Fecha de compra de stock: ${DateFormatter.formatDate(_purchaseDate)}',
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Permite abonos parciales / pago por partes'),
                  subtitle: const Text(
                    'Habilita cuotas con fecha de cobro y recordatorio por WhatsApp en ventas de este stock',
                  ),
                  value: _allowsPartialPayments,
                  onChanged: (v) => setState(() => _allowsPartialPayments = v),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _expensesCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Gastos adicionales de compra de stock (USD, opcional)',
                    hintText: '0.00 (ej. flete, envío proveedor)',
                    prefixIcon: Icon(Icons.local_shipping_outlined),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null;
                    final parsed = CurrencyFormatter.parseToCents(v);
                    if (parsed == null || parsed < 0) {
                      return 'Monto inválido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _expensesNoteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Detalle de gastos adicionales (opcional)',
                    hintText: 'Ej. Flete Servientrega / Embalaje',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas (opcional)',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Guardando...' : 'Guardar'),
        ),
      ],
    );
  }
}
