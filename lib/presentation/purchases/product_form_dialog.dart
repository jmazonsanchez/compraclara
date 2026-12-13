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
  final isCompact = MediaQuery.sizeOf(context).width < 600;
  if (isCompact) {
    return Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        fullscreenDialog: true,
        builder: (_) => _ProductFormDialog(
          purchaseId: purchaseId,
          defaultCategoryId: defaultCategoryId,
          existing: existing,
          fullScreen: true,
        ),
      ),
    );
  }
  return showDialog<bool>(
    context: context,
    builder: (_) => _ProductFormDialog(
      purchaseId: purchaseId,
      defaultCategoryId: defaultCategoryId,
      existing: existing,
      fullScreen: false,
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
    required this.fullScreen,
    this.existing,
  });

  final int purchaseId;
  final int defaultCategoryId;
  final bool fullScreen;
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
    final titleText = widget.existing == null
        ? (_savedCountInBatch > 0
            ? 'Nuevo Producto (+$_savedCountInBatch)'
            : 'Nuevo Producto')
        : 'Editar Producto';

    final categoryField = DropdownButtonFormField<int>(
      initialValue: categories.any((c) => c.id == _categoryId)
          ? _categoryId
          : (categories.isNotEmpty ? categories.first.id : null),
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Categoría *',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      items: [
        for (final c in categories)
          DropdownMenuItem(
            value: c.id,
            child: Text(c.name, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (v) {
        if (v != null) setState(() => _categoryId = v);
      },
    );

    final genderField = DropdownButtonFormField<String>(
      initialValue: _gender,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Género',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      items: const [
        DropdownMenuItem(value: ProductGender.mujer, child: Text('Mujer')),
        DropdownMenuItem(value: ProductGender.hombre, child: Text('Hombre')),
        DropdownMenuItem(value: ProductGender.unisex, child: Text('Unisex')),
      ],
      onChanged: (v) {
        if (v != null) setState(() => _gender = v);
      },
    );

    final qtyField = TextFormField(
      controller: _qtyCtrl,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Cantidad *',
        hintText: '1',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      validator: (v) {
        final n = int.tryParse(v?.trim() ?? '');
        if (n == null || n <= 0) return 'Mayor a 0';
        return null;
      },
    );

    final costField = TextFormField(
      controller: _costCtrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: const InputDecoration(
        labelText: 'Costo (USD) *',
        hintText: '0.00',
        prefixText: '\$ ',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      validator: (v) {
        final c = CurrencyFormatter.parseToCents(v ?? '');
        if (c == null || c < 0) return 'Monto inválido';
        return null;
      },
    );

    final saleField = TextFormField(
      controller: _saleCtrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: const InputDecoration(
        labelText: 'Precio Venta *',
        hintText: '0.00',
        prefixText: '\$ ',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      validator: (v) {
        final c = CurrencyFormatter.parseToCents(v ?? '');
        if (c == null || c < 0) return 'Monto inválido';
        return null;
      },
    );

    final sizeField = TextFormField(
      controller: _sizeCtrl,
      textCapitalization: TextCapitalization.characters,
      decoration: const InputDecoration(
        labelText: 'Talla',
        hintText: 'Ej. S, M, L, 38',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );

    final colorField = TextFormField(
      controller: _colorCtrl,
      textCapitalization: TextCapitalization.sentences,
      decoration: const InputDecoration(
        labelText: 'Color',
        hintText: 'Ej. Negro, Rosa',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );

    final skuField = TextFormField(
      controller: _skuCtrl,
      decoration: const InputDecoration(
        labelText: 'SKU / Código',
        hintText: 'Opcional',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );

    final brandField = TextFormField(
      controller: _brandCtrl,
      textCapitalization: TextCapitalization.words,
      decoration: const InputDecoration(
        labelText: 'Marca (opcional)',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );

    final formContent = LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 480;
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            widget.fullScreen ? 16 : 20,
            12,
            widget.fullScreen ? 16 : 20,
            24,
          ),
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
                        'Toca para portada',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 92,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount:
                        _photos.length + (_photos.length < _maxPhotos ? 1 : 0),
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, idx) {
                      if (idx == 0 && _photos.length < _maxPhotos) {
                        return InkWell(
                          onTap: _pickPhotos,
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 88,
                            height: 88,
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
                                  size: 26,
                                ),
                                const SizedBox(height: 4),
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
                              width: 88,
                              height: 88,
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
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primary,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Portada',
                                  style: TextStyle(
                                    color: scheme.onPrimary,
                                    fontSize: 10,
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
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: scheme.surface.withValues(alpha: 0.92),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  size: 15,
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
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del producto *',
                    hintText: 'Ej. Blusa Satinada Manga Larga',
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                ),
                const SizedBox(height: 14),
                if (isNarrow) ...[
                  // Diseño amplio para móvil: máx. 2 campos cómodos por fila
                  categoryField,
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: genderField),
                      const SizedBox(width: 12),
                      Expanded(child: qtyField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: costField),
                      const SizedBox(width: 12),
                      Expanded(child: saleField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: sizeField),
                      const SizedBox(width: 12),
                      Expanded(child: colorField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: skuField),
                      const SizedBox(width: 12),
                      Expanded(child: brandField),
                    ],
                  ),
                ] else ...[
                  // Diseño amplio para tablet/escritorio
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: categoryField),
                      const SizedBox(width: 12),
                      Expanded(child: genderField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 110, child: qtyField),
                      const SizedBox(width: 12),
                      Expanded(child: costField),
                      const SizedBox(width: 12),
                      Expanded(child: saleField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: sizeField),
                      const SizedBox(width: 12),
                      Expanded(child: colorField),
                      const SizedBox(width: 12),
                      Expanded(child: skuField),
                    ],
                  ),
                  const SizedBox(height: 14),
                  brandField,
                ],
                const SizedBox(height: 10),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Visible en Catálogo de disponibles'),
                  subtitle: const Text(
                    'Se incluye en Catálogo PDF y futuro Punto de Venta Web',
                  ),
                  value: _isPublicCatalog,
                  onChanged: (v) => setState(() => _isPublicCatalog = v),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 3,
                  minLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas (opcional)',
                    alignLabelWithHint: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    final bottomBar = Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(
          top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.4)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (widget.existing == null) ...[
              Expanded(
                child: FilledButton.tonal(
                  onPressed: _saving ? null : () => _save(keepAdding: true),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text(
                    'Guardar y otro',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: FilledButton.icon(
                onPressed: _saving ? null : () => _save(keepAdding: false),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.check_rounded, size: 20),
                label: Text(_saving ? 'Guardando...' : 'Guardar'),
              ),
            ),
          ],
        ),
      ),
    );

    if (widget.fullScreen) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Cerrar',
            onPressed: _saving
                ? null
                : () => Navigator.of(context).pop(_savedCountInBatch > 0),
            icon: const Icon(Icons.close_rounded),
          ),
          title: Text(titleText),
        ),
        body: Column(
          children: [
            Expanded(child: formContent),
            bottomBar,
          ],
        ),
      );
    }

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 740),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      titleText,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Cerrar',
                    onPressed: _saving
                        ? null
                        : () =>
                            Navigator.of(context).pop(_savedCountInBatch > 0),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(child: formContent),
            bottomBar,
          ],
        ),
      ),
    );
  }
}
