import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/catalog_pdf_service.dart';
import '../../core/utils/currency_formatter.dart';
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
  int? _purchaseFilter;
  String? _genderFilter;
  bool _showSizeColor = true;
  bool _showStockBadge = true;
  final Set<int> _excludedIds = {};
  bool _generating = false;

  Future<void> _generateAndShare(
    List<ProductWithStock> selectedItems, {
    required bool previewMode,
  }) async {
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
      final config = ref.read(businessConfigStreamProvider).asData?.value;
      final media = ref.read(mediaStorageProvider);
      final bytes = await CatalogPdfService.buildCatalogPdf(
        config: config,
        items: selectedItems,
        media: media,
        showSizeColor: _showSizeColor,
        showStockBadge: _showStockBadge,
      );
      if (previewMode) {
        await Printing.layoutPdf(onLayout: (_) async => bytes);
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [
              XFile.fromData(
                bytes,
                mimeType: 'application/pdf',
                name: 'Catalogo_CompraClara.pdf',
              ),
            ],
            text:
                '✨ Te comparto nuestro catálogo actualizado de productos disponibles.',
            subject: 'Catálogo de Productos Disponibles',
          ),
        );
      }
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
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
                                    labelText: 'Filtrar por compra',
                                  ),
                                  items: [
                                    const DropdownMenuItem<int?>(
                                      value: null,
                                      child: Text('Todas las habilitadas'),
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
                            spacing: 12,
                            runSpacing: 4,
                            children: [
                              FilterChip(
                                label: const Text('Mostrar talla/color'),
                                selected: _showSizeColor,
                                onSelected: (v) =>
                                    setState(() => _showSizeColor = v),
                              ),
                              FilterChip(
                                label: const Text('Mostrar stock disponible'),
                                selected: _showStockBadge,
                                onSelected: (v) =>
                                    setState(() => _showStockBadge = v),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              FilledButton.icon(
                                onPressed: _generating
                                    ? null
                                    : () => _generateAndShare(
                                          selected,
                                          previewMode: false,
                                        ),
                                icon: const Icon(Icons.share_rounded),
                                label: Text(
                                  'Compartir Catálogo PDF (${selected.length})',
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: _generating
                                    ? null
                                    : () => _generateAndShare(
                                          selected,
                                          previewMode: true,
                                        ),
                                icon: const Icon(Icons.picture_as_pdf_outlined),
                                label: const Text('Vista previa PDF'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            'No hay productos disponibles para el catálogo con estos filtros.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: scheme.onSurfaceVariant),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, idx) {
                            final item = filtered[idx];
                            final included =
                                !_excludedIds.contains(item.product.id);
                            return Card(
                              child: ListTile(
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
                                      _excludedIds.remove(item.product.id);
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
                                    ],
                                  ),
                                ),
                                trailing: IconButton(
                                  tooltip: 'Compartir solo este producto',
                                  onPressed: () =>
                                      CatalogPdfService.shareSingleProduct(
                                    item: item,
                                    config: config,
                                    media: ref.read(mediaStorageProvider),
                                  ),
                                  icon: const Icon(Icons.share_outlined),
                                ),
                              ),
                            );
                          },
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
