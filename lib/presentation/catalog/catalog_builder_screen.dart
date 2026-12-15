import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/catalog_pdf_service.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/product_images_codec.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/inventory_models.dart';

/// Módulo de Catálogos de Productos Disponibles (solo `stock_disponible > 0`
/// y `is_public_catalog = 1` de compras `HABILITADAS`, sin exponer jamás costos).
class CatalogBuilderScreen extends ConsumerStatefulWidget {
  const CatalogBuilderScreen({super.key});

  @override
  ConsumerState<CatalogBuilderScreen> createState() =>
      _CatalogBuilderScreenState();
}

class _CatalogBuilderScreenState extends ConsumerState<CatalogBuilderScreen> {
  final _titleCtrl = TextEditingController();
  String? _titleError;
  int? _purchaseFilter;
  String? _genderFilter;
  bool _includeCoverAndClosing = true;
  bool _groupByCategory = false;
  bool _showSizeColor = true;
  bool _showStockBadge = true;
  final Set<int> _excludedIds = {};
  bool _generating = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  String _buildSafePdfFileName(String rawTitle) {
    final cleaned = rawTitle
        .trim()
        .replaceAll(RegExp(r'[\\/:*?"<>|]+'), '')
        .replaceAll(RegExp(r'\s+'), '_');
    final base = cleaned.isEmpty ? 'Catalogo' : cleaned;
    return base.toLowerCase().endsWith('.pdf') ? base : '$base.pdf';
  }

  Future<void> _generateAndShare(
    List<ProductWithStock> selectedItems, {
    required bool previewMode,
    bool sendToTelegram = false,
  }) async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(() => _titleError = 'Ingresa un título para el catálogo');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El título del catálogo es obligatorio.'),
        ),
      );
      return;
    }
    if (_titleError != null) {
      setState(() => _titleError = null);
    }

    if (selectedItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona al menos un producto disponible.'),
        ),
      );
      return;
    }
    setState(() => _generating = true);
    try {
      final config = await ref.read(adminRepositoryProvider).getConfig();
      final media = ref.read(mediaStorageProvider);
      final fileName = _buildSafePdfFileName(title);
      final bytes = await CatalogPdfService.buildCatalogPdf(
        config: config,
        items: selectedItems,
        media: media,
        title: title,
        includeCoverAndClosing: _includeCoverAndClosing,
        groupByCategory: _groupByCategory,
        showSizeColor: _showSizeColor,
        showStockBadge: _showStockBadge,
      );
      if (sendToTelegram) {
        final company = (config?.companyName.isNotEmpty ?? false)
            ? config!.companyName
            : AppConstants.appName;
        final res = await ref.read(telegramServiceProvider).sendDocument(
              bytes: bytes,
              fileName: fileName,
              caption:
                  '✨ <b>$title</b> · $company\n'
                  '${selectedItems.length} producto(s) disponibles',
              toCatalogChannel: true,
            );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(res.message)),
        );
      } else if (previewMode) {
        await Printing.layoutPdf(
          name: fileName,
          onLayout: (_) async => bytes,
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [
              XFile.fromData(
                bytes,
                mimeType: 'application/pdf',
                name: fileName,
              ),
            ],
            text: '✨ Te comparto nuestro catálogo: *$title*.',
            subject: title,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  Future<void> _publishProductToTelegram(ProductWithStock item) async {
    setState(() => _generating = true);
    try {
      final config = await ref.read(adminRepositoryProvider).getConfig();
      final media = ref.read(mediaStorageProvider);
      final res = await ref.read(telegramServiceProvider).publishProductToChannel(
            item: item,
            config: config,
            media: media,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.message)),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final summaries =
        ref.watch(purchaseSummariesProvider).asData?.value ?? const [];
    final enabledPurchases = summaries
        .where((s) => s.purchase.status == PurchaseStatus.habilitada)
        .toList();
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final themeState = ref.watch(activeThemeStateProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Disponibles')),
      body: SafeArea(
        child: FutureBuilder<List<ProductWithStock>>(
          future: ref.watch(inventoryRepositoryProvider).getProductsWithStock(
                onlyAvailable: true,
                onlyPublicCatalog: true,
                onlyEnabledPurchases: true,
              ),
          builder: (context, snap) {
            final all = snap.data ?? const [];
            final filtered = all.where((item) {
              if (_purchaseFilter != null &&
                  item.product.purchaseId != _purchaseFilter) {
                return false;
              }
              if (_genderFilter != null &&
                  item.product.gender != _genderFilter) {
                return false;
              }
              return true;
            }).toList();

            final selected = filtered
                .where((i) => !_excludedIds.contains(i.product.id))
                .toList();

            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                          // Encabezado del formato Celular 9:16 + paleta activa
                          Row(
                            children: [
                              Icon(
                                Icons.smartphone_rounded,
                                size: 18,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Catálogo Celular 9:16',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer
                                      .withValues(alpha: 0.7),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.palette_outlined,
                                      size: 14,
                                      color: scheme.onPrimaryContainer,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      themeState.palette.lightName,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: scheme.onPrimaryContainer,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '1 producto protagonista por pantalla sin zoom, con portada, cierre y enlace directo a WhatsApp.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _titleCtrl,
                            textCapitalization: TextCapitalization.sentences,
                            onChanged: (_) => setState(() {
                              if (_titleError != null &&
                                  _titleCtrl.text.trim().isNotEmpty) {
                                _titleError = null;
                              }
                            }),
                            decoration: InputDecoration(
                              labelText: 'Título del catálogo *',
                              hintText: 'Ej. Nueva Colección Diciembre',
                              helperText: _titleCtrl.text.trim().isEmpty
                                  ? 'Obligatorio · Se usará como nombre del archivo .pdf'
                                  : 'Archivo: ${_buildSafePdfFileName(_titleCtrl.text)}',
                              errorText: _titleError,
                              prefixIcon: const Icon(Icons.title_rounded),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              SizedBox(
                                width: 220,
                                child: DropdownButtonFormField<int?>(
                                  initialValue: _purchaseFilter,
                                  isExpanded: true,
                                  decoration: const InputDecoration(
                                    labelText: 'Filtrar por ingreso de stock',
                                  ),
                                  items: [
                                    const DropdownMenuItem<int?>(
                                      value: null,
                                      child: Text('Todo el stock habilitado'),
                                    ),
                                    for (final p in enabledPurchases)
                                      DropdownMenuItem<int?>(
                                        value: p.purchase.id,
                                        child: Text(
                                          p.purchase.name,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                  onChanged: (v) =>
                                      setState(() => _purchaseFilter = v),
                                ),
                              ),
                              SizedBox(
                                width: 160,
                                child: DropdownButtonFormField<String?>(
                                  initialValue: _genderFilter,
                                  isExpanded: true,
                                  decoration: const InputDecoration(
                                    labelText: 'Género',
                                  ),
                                  items: const [
                                    DropdownMenuItem<String?>(
                                      value: null,
                                      child: Text('Todos'),
                                    ),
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
                                  onChanged: (v) =>
                                      setState(() => _genderFilter = v),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              FilterChip(
                                label: const Text('Portada y cierre'),
                                selected: _includeCoverAndClosing,
                                onSelected: (v) => setState(
                                  () => _includeCoverAndClosing = v,
                                ),
                              ),
                              FilterChip(
                                label: const Text('Ordenar por categoría'),
                                selected: _groupByCategory,
                                onSelected: (v) =>
                                    setState(() => _groupByCategory = v),
                              ),
                              FilterChip(
                                label: const Text('Talla/color'),
                                selected: _showSizeColor,
                                onSelected: (v) =>
                                    setState(() => _showSizeColor = v),
                              ),
                              FilterChip(
                                label: const Text('Stock disponible'),
                                selected: _showStockBadge,
                                onSelected: (v) =>
                                    setState(() => _showStockBadge = v),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          'No hay productos disponibles para el catálogo con estos filtros.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      ),
                    )
                  else
                    for (final item in filtered)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Builder(
                          builder: (context) {
                            final included =
                                !_excludedIds.contains(item.product.id);
                            final imagePaths = ProductImagesCodec.parse(
                              item.product.imagePath,
                            );
                            final media = ref.read(mediaStorageProvider);
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    ListTile(
                                      onTap: () => setState(() {
                                        if (included) {
                                          _excludedIds.add(item.product.id);
                                        } else {
                                          _excludedIds.remove(item.product.id);
                                        }
                                      }),
                                      leading: Checkbox(
                                        value: included,
                                        onChanged: (v) => setState(() {
                                          if (v == true) {
                                            _excludedIds
                                                .remove(item.product.id);
                                          } else {
                                            _excludedIds.add(item.product.id);
                                          }
                                        }),
                                      ),
                                      title: Text(
                                        item.product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      subtitle: Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Wrap(
                                          spacing: 8,
                                          runSpacing: 2,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              CurrencyFormatter.formatCents(
                                                item.product.salePriceCents,
                                              ),
                                              style: TextStyle(
                                                fontWeight: FontWeight.w800,
                                                color: scheme.primary,
                                              ),
                                            ),
                                            Text(
                                              '${item.categoryName} · ${item.product.gender} · Disp: ${item.availableQty}',
                                              style: TextStyle(
                                                color: scheme.onSurfaceVariant,
                                              ),
                                            ),
                                            if (imagePaths.isNotEmpty)
                                              Text(
                                                '· ${imagePaths.length} ${imagePaths.length == 1 ? 'foto' : 'fotos'}',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: scheme.primary,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            tooltip:
                                                'Publicar producto en Telegram',
                                            onPressed: _generating
                                                ? null
                                                : () =>
                                                    _publishProductToTelegram(
                                                      item,
                                                    ),
                                            icon: const Icon(
                                              Icons.send_rounded,
                                              size: 20,
                                            ),
                                          ),
                                          IconButton(
                                            tooltip:
                                                'Compartir solo este producto',
                                            onPressed: () =>
                                                CatalogPdfService
                                                    .shareSingleProduct(
                                              item: item,
                                              config: config,
                                              media: media,
                                            ),
                                            icon: const Icon(
                                              Icons.share_outlined,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (imagePaths.isNotEmpty)
                                      _CatalogPhotoStrip(
                                        productName: item.product.name,
                                        paths: imagePaths,
                                        media: media,
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: scheme.outlineVariant.withValues(alpha: 0.4),
                      ),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        OutlinedButton.icon(
                          onPressed: _generating
                              ? null
                              : () => _generateAndShare(
                                    selected,
                                    previewMode: true,
                                  ),
                          icon: const Icon(
                            Icons.picture_as_pdf_outlined,
                            size: 18,
                          ),
                          label: const Text('Previa'),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.tonalIcon(
                          onPressed: _generating
                              ? null
                              : () => _generateAndShare(
                                    selected,
                                    previewMode: false,
                                    sendToTelegram: true,
                                  ),
                          icon: const Icon(Icons.send_rounded, size: 17),
                          label: const Text('Telegram'),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _generating
                                ? null
                                : () => _generateAndShare(
                                      selected,
                                      previewMode: false,
                                    ),
                            icon: const Icon(Icons.share_rounded, size: 18),
                            label: Text(
                              _generating
                                  ? 'Generando...'
                                  : 'PDF (${selected.length})',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CatalogPhotoStrip extends StatefulWidget {
  const _CatalogPhotoStrip({
    required this.productName,
    required this.paths,
    required this.media,
  });

  final String productName;
  final List<String> paths;
  final MediaStorageService media;

  @override
  State<_CatalogPhotoStrip> createState() => _CatalogPhotoStripState();
}

class _CatalogPhotoStripState extends State<_CatalogPhotoStrip> {
  late Future<List<Uint8List?>> _imagesFuture;

  @override
  void initState() {
    super.initState();
    _imagesFuture = _loadAll();
  }

  @override
  void didUpdateWidget(covariant _CatalogPhotoStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.paths.join('|') != widget.paths.join('|')) {
      _imagesFuture = _loadAll();
    }
  }

  Future<List<Uint8List?>> _loadAll() {
    return Future.wait(widget.paths.map((p) => widget.media.readBytes(p)));
  }

  void _openViewer(List<Uint8List> validImages, int initialIndex) {
    final controller = PageController(initialPage: initialIndex);
    var currentIndex = initialIndex;
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => Dialog.fullscreen(
          child: Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              title: Text(
                '${widget.productName} (${currentIndex + 1}/${validImages.length})',
              ),
            ),
            body: PageView.builder(
              controller: controller,
              itemCount: validImages.length,
              onPageChanged: (i) => setDialogState(() => currentIndex = i),
              itemBuilder: (_, i) => InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: Center(
                  child: Image.memory(validImages[i], fit: BoxFit.contain),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FutureBuilder<List<Uint8List?>>(
      future: _imagesFuture,
      builder: (context, snap) {
        final raw = snap.data ?? const [];
        final valid = raw.whereType<Uint8List>().where((b) => b.isNotEmpty).toList();
        if (valid.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 118,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: valid.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) => InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _openViewer(valid, i),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 118,
                  height: 118,
                  color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
                  child: Image.memory(
                    valid[i],
                    fit: BoxFit.cover,
                    cacheWidth: 280,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
