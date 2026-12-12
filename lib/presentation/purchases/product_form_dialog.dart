import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/product_images_codec.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';

/// Formulario Nuevo / Editar Producto con:
/// - Múltiples fotos comprimidas automáticamente (con selección de portada Principal)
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

class _DraftPhoto {
  const _DraftPhoto({
    this.existingPath,
    required this.bytes,
  });

  final String? existingPath;
  final Uint8List bytes;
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
  static const int _maxPhotos = 10;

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
  final List<_DraftPhoto> _photos = [];
  bool _photosDirty = false;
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
      final existingPaths = ProductImagesCodec.parse(e.imagePath);
      if (existingPaths.isNotEmpty) {
        _loadExistingPhotos(existingPaths);
      }
    }
  }

  Future<void> _loadExistingPhotos(List<String> paths) async {
    final media = ref.read(mediaStorageProvider);
    final loaded = <_DraftPhoto>[];
    for (final path in paths) {
      final bytes = await media.readBytes(path);
      if (bytes != null && bytes.isNotEmpty) {
        loaded.add(_DraftPhoto(existingPath: path, bytes: bytes));
      }
    }
    if (mounted && loaded.isNotEmpty) {
      setState(() {
        _photos
          ..clear()
          ..addAll(loaded);
      });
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

  Future<void> _pickPhotos() async {
    final remaining = _maxPhotos - _photos.length;
    if (remaining <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Puedes agregar hasta $_maxPhotos fotos por producto.'),
        ),
      );
      return;
    }

    try {
      final added = <_DraftPhoto>[];
      if (kIsWeb) {
        final picked = await FilePicker.pickFiles(
          type: FileType.image,
        );
        if (picked.isEmpty) return;
        for (final file in picked.take(remaining)) {
          final raw = await file.xFile.readAsBytes();
          if (raw.isEmpty) continue;
          final compressed = MediaStorageService.compressImageBytes(raw);
          added.add(_DraftPhoto(bytes: compressed));
        }
      } else {
        List<XFile> picked = await _picker.pickMultiImage();
        if (picked.isEmpty) return;
        if (picked.length > remaining) {
          picked = picked.take(remaining).toList();
        }
        for (final file in picked) {
          final raw = await file.readAsBytes();
          if (raw.isEmpty) continue;
          final compressed = MediaStorageService.compressImageBytes(raw);
          added.add(_DraftPhoto(bytes: compressed));
        }
      }

      if (added.isNotEmpty && mounted) {
        setState(() {
          _photos.addAll(added);
          _photosDirty = true;
        });
      }
    } catch (e) {
      // Fallback a selección individual si el navegador/plataforma no soporta multi-select.
      try {
        final single = await _picker.pickImage(source: ImageSource.gallery);
        if (single == null) return;
        final raw = await single.readAsBytes();
        final compressed = MediaStorageService.compressImageBytes(raw);
        if (mounted) {
          setState(() {
            _photos.add(_DraftPhoto(bytes: compressed));
            _photosDirty = true;
          });
        }
      } catch (inner) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudieron cargar las fotos: $inner')),
        );
      }
    }
  }

  void _removePhotoAt(int index) {
    setState(() {
      _photos.removeAt(index);
      _photosDirty = true;
    });
  }

  void _makePrimaryPhoto(int index) {
    if (index <= 0 || index >= _photos.length) return;
    setState(() {
      final item = _photos.removeAt(index);
      _photos.insert(0, item);
      _photosDirty = true;
    });
  }

  Future<void> _save({required bool keepAdding}) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      String? encodedImagePaths;
      final updateImage = widget.existing == null || _photosDirty;

      if (updateImage) {
        final media = ref.read(mediaStorageProvider);
        final savedPaths = <String>[];
        for (final photo in _photos) {
          if (photo.existingPath != null && photo.existingPath!.isNotEmpty) {
            savedPaths.add(photo.existingPath!);
          } else {
            final saved = await media.saveCompressedImage(
              rawBytes: photo.bytes,
              folder: MediaFolder.products,
            );
            savedPaths.add(saved);
          }
        }
        encodedImagePaths = ProductImagesCodec.encode(savedPaths);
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
            imagePath: encodedImagePaths,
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
          _photos.clear();
          _photosDirty = false;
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
                // Galería multi-foto del producto
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _photos.isEmpty
                            ? 'Fotos del producto (opcional, puedes subir varias)'
                            : 'Fotos del producto (${_photos.length}/$_maxPhotos)',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    if (_photos.length > 1)
                      Text(
                        'Toca una para portada',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 84,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _photos.length + (_photos.length < _maxPhotos ? 1 : 0),
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, idx) {
                      if (idx == 0 && _photos.length < _maxPhotos) {
                        return InkWell(
                          onTap: _pickPhotos,
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainer,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: scheme.outlineVariant),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_photo_alternate_outlined,
                                  color: scheme.primary,
                                  size: 24,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  _photos.isEmpty ? 'Agregar' : '+ Fotos',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: scheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final photoIdx =
                          _photos.length < _maxPhotos ? idx - 1 : idx;
                      final photo = _photos[photoIdx];
                      final isPrimary = photoIdx == 0;

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          InkWell(
                            onTap: isPrimary
                                ? null
                                : () => _makePrimaryPhoto(photoIdx),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isPrimary
                                      ? scheme.primary
                                      : scheme.outlineVariant,
                                  width: isPrimary ? 2 : 1,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.memory(
                                  photo.bytes,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          if (isPrimary)
                            Positioned(
                              left: 4,
                              bottom: 4,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1.5,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primary,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Portada',
                                  style: TextStyle(
                                    color: scheme.onPrimary,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          Positioned(
                            top: 2,
                            right: 2,
                            child: InkWell(
                              onTap: () => _removePhotoAt(photoIdx),
                              borderRadius: BorderRadius.circular(999),
                              child: Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: scheme.surface.withValues(alpha: 0.9),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  size: 14,
                                  color: scheme.error,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del producto *',
                    hintText: 'Ej. Blusa Satinada',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: categories.any((c) => c.id == _categoryId)
                            ? _categoryId
                            : (categories.isNotEmpty
                                ? categories.first.id
                                : null),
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
                          labelText: 'Costo \$ *',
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
