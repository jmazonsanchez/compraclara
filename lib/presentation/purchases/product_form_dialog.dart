import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

/// Formulario Nuevo / Editar Producto con:
/// - Foto comprimida automáticamente
/// - Botón **`Guardar y agregar otro`** para carga rápida de lotes grandes (50+ productos)
Future<bool?> showProductFormDialog(
  BuildContext context,
  WidgetRef ref, {
  required int purchaseId,
  required int defaultCategoryId,
  ProductRow? existing,
}) {
  return showDialog<bool>(
    context: context,
    builder: (_) => _ProductFormDialog(
      purchaseId: purchaseId,
      defaultCategoryId: defaultCategoryId,
      existing: existing,
    ),
  );
}

class _ProductFormDialog extends ConsumerStatefulWidget {
  const _ProductFormDialog({
    required this.purchaseId,
    required this.defaultCategoryId,
    this.existing,
  });

  final int purchaseId;
  final int defaultCategoryId;
  final ProductRow? existing;

  @override
  ConsumerState<_ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends ConsumerState<_ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(text: '1');
  final _costCtrl = TextEditingController();
  final _saleCtrl = TextEditingController();
  final _sizeCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _picker = ImagePicker();

  late int _categoryId;
  String _gender = ProductGender.mujer;
  bool _isPublicCatalog = true;
  Uint8List? _pendingPhotoBytes;
  Uint8List? _existingPhotoPreviewBytes;
  String? _existingImagePath;
  bool _saving = false;
  int _savedCountInBatch = 0;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _categoryId = e?.categoryId ?? widget.defaultCategoryId;
    if (e != null) {
      _nameCtrl.text = e.name;
      _qtyCtrl.text = '${e.initialQty}';
      _costCtrl.text = (e.costPriceCents / 100).toStringAsFixed(2);
      _saleCtrl.text = (e.salePriceCents / 100).toStringAsFixed(2);
      _sizeCtrl.text = e.size ?? '';
      _colorCtrl.text = e.color ?? '';
      _brandCtrl.text = e.brand ?? '';
      _skuCtrl.text = e.sku ?? '';
      _notesCtrl.text = e.notes ?? '';
      _gender = e.gender;
      _isPublicCatalog = e.isPublicCatalog;
      _existingImagePath = e.imagePath;
      if (e.imagePath != null && e.imagePath!.isNotEmpty) {
        _loadExistingPhoto(e.imagePath!);
      }
    }
  }

  Future<void> _loadExistingPhoto(String path) async {
    final bytes = await ref.read(mediaStorageProvider).readBytes(path);
    if (mounted && bytes != null && bytes.isNotEmpty) {
      setState(() => _existingPhotoPreviewBytes = bytes);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _costCtrl.dispose();
    _saleCtrl.dispose();
    _sizeCtrl.dispose();
    _colorCtrl.dispose();
    _brandCtrl.dispose();
    _skuCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;
      final raw = await picked.readAsBytes();
      final compressed = MediaStorageService.compressImageBytes(raw);
      setState(() => _pendingPhotoBytes = compressed);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar la foto: $e')),
      );
    }
  }

  Future<void> _save({required bool keepAdding}) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      String? imagePath = _existingImagePath;
      var updateImage = false;
      if (_pendingPhotoBytes != null) {
        imagePath = await ref.read(mediaStorageProvider).saveCompressedImage(
              rawBytes: _pendingPhotoBytes!,
              folder: MediaFolder.products,
            );
        updateImage = true;
      }

      final qty = int.parse(_qtyCtrl.text.trim());
      final costCents = CurrencyFormatter.parseToCents(_costCtrl.text)!;
      final saleCents = CurrencyFormatter.parseToCents(_saleCtrl.text)!;

      await ref.read(inventoryRepositoryProvider).saveProduct(
            id: widget.existing?.id,
            purchaseId: widget.purchaseId,
            categoryId: _categoryId,
            name: _nameCtrl.text,
            gender: _gender,
            initialQty: qty,
            costPriceCents: costCents,
            salePriceCents: saleCents,
            isPublicCatalog: _isPublicCatalog,
            sku: _skuCtrl.text,
            size: _sizeCtrl.text,
            color: _colorCtrl.text,
            brand: _brandCtrl.text,
            notes: _notesCtrl.text,
            imagePath: imagePath,
            updateImage: updateImage,
          );
      ref.read(dataRevisionProvider.notifier).bump();

      if (!mounted) return;
      if (keepAdding && widget.existing == null) {
        setState(() {
          _savedCountInBatch += 1;
          _nameCtrl.clear();
          _qtyCtrl.text = '1';
          _sizeCtrl.clear();
          _colorCtrl.clear();
          _skuCtrl.clear();
          _notesCtrl.clear();
          _pendingPhotoBytes = null;
          _existingImagePath = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Producto #$_savedCountInBatch guardado. Listo para ingresar el siguiente.',
            ),
          ),
        );
      } else {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Bad state: ', '')),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        ref.watch(activeCategoriesProvider).asData?.value ?? const [];
    final scheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? (_savedCountInBatch > 0
                ? 'Nuevo Producto (+$_savedCountInBatch guardados)'
                : 'Nuevo Producto')
            : 'Editar Producto',
      ),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: _pickPhoto,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                        child: (_pendingPhotoBytes ??
                                    _existingPhotoPreviewBytes) !=
                                null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(13),
                                child: Image.memory(
                                  (_pendingPhotoBytes ??
                                      _existingPhotoPreviewBytes)!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Icon(
                                Icons.add_a_photo_outlined,
                                color: scheme.primary,
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _nameCtrl,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: 'Nombre del producto *',
                          hintText: 'Ej. Blusa Satinada',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Requerido'
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: categories.any((c) => c.id == _categoryId)
                            ? _categoryId
                            : (categories.isNotEmpty ? categories.first.id : null),
                        isExpanded: true,
                        decoration:
                            const InputDecoration(labelText: 'Categoría'),
                        items: [
                          for (final c in categories)
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _categoryId = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _gender,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Género'),
                        items: const [
                          DropdownMenuItem(
                            value: ProductGender.mujer,
                            child: Text('Mujer'),
                          ),
                          DropdownMenuItem(
                            value: ProductGender.hombre,
                            child: Text('Hombre'),
                          ),
                          DropdownMenuItem(
                            value: ProductGender.unisex,
                            child: Text('Unisex'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _gender = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      width: 84,
                      child: TextFormField(
                        controller: _qtyCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Cant. *'),
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n <= 0) return '> 0';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _costCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Compra \$ *',
                          hintText: '0.00',
                        ),
                        validator: (v) {
                          final c = CurrencyFormatter.parseToCents(v ?? '');
                          if (c == null || c < 0) return 'Inválido';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _saleCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Venta \$ *',
                          hintText: '0.00',
                        ),
                        validator: (v) {
                          final c = CurrencyFormatter.parseToCents(v ?? '');
                          if (c == null || c < 0) return 'Inválido';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _sizeCtrl,
                        decoration: const InputDecoration(labelText: 'Talla'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _colorCtrl,
                        decoration: const InputDecoration(labelText: 'Color'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _skuCtrl,
                        decoration: const InputDecoration(labelText: 'SKU'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _brandCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Marca (opcional)',
                  ),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Visible en Catálogo de disponibles'),
                  subtitle: const Text(
                    'Se incluye en Catálogo PDF y futuro Punto de Venta Web',
                  ),
                  value: _isPublicCatalog,
                  onChanged: (v) => setState(() => _isPublicCatalog = v),
                ),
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
          onPressed: _saving
              ? null
              : () => Navigator.of(context).pop(_savedCountInBatch > 0),
          child: const Text('Cerrar'),
        ),
        if (widget.existing == null)
          FilledButton.tonal(
            onPressed: _saving ? null : () => _save(keepAdding: true),
            child: const Text('Guardar y agregar otro'),
          ),
        FilledButton(
          onPressed: _saving ? null : () => _save(keepAdding: false),
          child: Text(_saving ? 'Guardando...' : 'Guardar'),
        ),
      ],
    );
  }
}
