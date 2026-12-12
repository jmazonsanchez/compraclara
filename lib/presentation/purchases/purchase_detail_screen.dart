import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/catalog_pdf_service.dart';
import '../../core/services/receipt_and_report_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/product_images_codec.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/inventory_models.dart';
import '../../domain/models/sales_models.dart';
import '../sales/sale_detail_screen.dart';
import 'product_form_dialog.dart';
import 'purchase_form_dialog.dart';

class PurchaseDetailView extends ConsumerStatefulWidget {
  const PurchaseDetailView({
    super.key,
    required this.purchaseId,
    this.embedded = false,
  });

  final int purchaseId;
  final bool embedded;

  @override
  ConsumerState<PurchaseDetailView> createState() => _PurchaseDetailViewState();
}

class _PurchaseDetailViewState extends ConsumerState<PurchaseDetailView> {
  int _subTab = 0; // 0 = Productos/Stock, 1 = Ventas de esta compra
  String _search = '';

  Future<void> _openStockAdjustmentDialog(ProductWithStock item) async {
    var type = StockAdjustmentType.usoPropio;
    final qtyCtrl = TextEditingController(text: '1');
    final reasonCtrl = TextEditingController();
    String? err;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Salida sin venta'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${item.product.name} · Disponible: ${item.availableQty}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Tipo de salida'),
                  items: const [
                    DropdownMenuItem(
                      value: StockAdjustmentType.usoPropio,
                      child: Text('Uso propio'),
                    ),
                    DropdownMenuItem(
                      value: StockAdjustmentType.regalo,
                      child: Text('Regalo'),
                    ),
                    DropdownMenuItem(
                      value: StockAdjustmentType.mermaDanado,
                      child: Text('Merma / Dañado'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => type = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: qtyCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Cantidad'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: reasonCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Motivo (opcional)',
                  ),
                ),
                if (err != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    err!,
                    style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                  ),
                ],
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
                final q = int.tryParse(qtyCtrl.text.trim()) ?? 0;
                try {
                  await ref
                      .read(inventoryRepositoryProvider)
                      .registerStockAdjustment(
                        productId: item.product.id,
                        adjustmentType: type,
                        quantity: q,
                        reason: reasonCtrl.text,
                      );
                  ref.read(dataRevisionProvider.notifier).bump();
                  if (ctx.mounted) Navigator.of(ctx).pop();
                } catch (e) {
                  setModalState(
                    () => err = e.toString().replaceFirst('Bad state: ', ''),
                  );
                }
              },
              child: const Text('Registrar salida'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteProduct(ProductWithStock item) async {
    try {
      await ref
          .read(inventoryRepositoryProvider)
          .deleteProductLogical(item.product.id);
      ref.read(dataRevisionProvider.notifier).bump();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '"${item.product.name}" movido a Papelera. Inversión recalculada.',
          ),
        ),
      );
    } on ProductHasSalesException catch (e) {
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded),
          title: const Text('No se puede eliminar'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cerrar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                setState(() => _subTab = 1);
              },
              child: const Text('Ver ventas asociadas'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _exportPurchaseReport(
    PurchaseSummary summary,
    List<ProductWithStock> products,
    List<SaleWithDetails> sales, {
    required bool asPdf,
  }) async {
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    if (asPdf) {
      final bytes = await ReceiptAndReportService.buildPurchaseReportPdf(
        summary: summary,
        products: products,
        sales: sales,
        config: config,
      );
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              mimeType: 'application/pdf',
              name: 'Reporte_Compra_${summary.purchase.sequenceNumber}.pdf',
            ),
          ],
          subject: 'Reporte ${summary.purchase.name}',
        ),
      );
    } else {
      final bytes = ReceiptAndReportService.buildPurchaseReportCsv(
        summary: summary,
        products: products,
        sales: sales,
      );
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              mimeType: 'text/csv',
              name: 'Reporte_Compra_${summary.purchase.sequenceNumber}.csv',
            ),
          ],
          subject: 'Reporte CSV ${summary.purchase.name}',
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final summariesAsync = ref.watch(purchaseSummariesProvider);
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final allSalesAsync = ref.watch(allSalesDetailsProvider);
    final scheme = Theme.of(context).colorScheme;

    final summary = summariesAsync.asData?.value
        .where((s) => s.purchase.id == widget.purchaseId)
        .firstOrNull;

    if (summary == null) {
      final empty = const Center(child: CircularProgressIndicator());
      return widget.embedded ? empty : Scaffold(appBar: AppBar(), body: empty);
    }

    final purchaseSales = (allSalesAsync.asData?.value ?? const [])
        .where(
          (s) => s.items.any((i) => i.item.purchaseId == widget.purchaseId),
        )
        .toList();

    final products =
        ref.watch(purchaseProductsProvider(widget.purchaseId)).asData?.value ??
            const [];
    final filteredProducts = _search.isEmpty
        ? products
        : products
            .where(
              (p) =>
                  p.product.name
                      .toLowerCase()
                      .contains(_search.toLowerCase()) ||
                  (p.product.size ?? '')
                      .toLowerCase()
                      .contains(_search.toLowerCase()) ||
                  (p.product.color ?? '')
                      .toLowerCase()
                      .contains(_search.toLowerCase()),
            )
            .toList();

    final body = Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              summary.purchase.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (action) async {
                              final repo =
                                  ref.read(inventoryRepositoryProvider);
                              if (action == 'edit') {
                                await showPurchaseFormDialog(
                                  context,
                                  ref,
                                  existing: summary.purchase,
                                );
                              } else if (action == 'toggle_status') {
                                final next = summary.purchase.status ==
                                        PurchaseStatus.habilitada
                                    ? PurchaseStatus.completada
                                    : PurchaseStatus.habilitada;
                                await repo.updatePurchaseStatus(
                                  summary.purchase.id,
                                  next,
                                );
                                ref.read(dataRevisionProvider.notifier).bump();
                              } else if (action == 'pdf') {
                                await _exportPurchaseReport(
                                  summary,
                                  products,
                                  purchaseSales,
                                  asPdf: true,
                                );
                                } else if (action == 'csv') {
                                  await _exportPurchaseReport(
                                    summary,
                                    products,
                                    purchaseSales,
                                    asPdf: false,
                                  );
                                } else if (action == 'delete') {
                                  try {
                                    await repo
                                        .softDeletePurchase(summary.purchase.id);
                                    ref
                                        .read(dataRevisionProvider.notifier)
                                        .bump();
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '"${summary.purchase.name}" movida a Papelera.',
                                        ),
                                      ),
                                    );
                                    if (!widget.embedded) {
                                      Navigator.of(context).pop();
                                    }
                                  } catch (e) {
                                    if (!context.mounted) return;
                                    await showDialog<void>(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        icon: const Icon(
                                          Icons.warning_amber_rounded,
                                        ),
                                        title: const Text(
                                          'No se puede eliminar',
                                        ),
                                        content: Text(
                                          e
                                              .toString()
                                              .replaceFirst('Bad state: ', ''),
                                        ),
                                        actions: [
                                          FilledButton(
                                            onPressed: () =>
                                                Navigator.of(ctx).pop(),
                                            child: const Text('Entendido'),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                }
                              },
                              itemBuilder: (_) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Text('Editar ingreso de stock'),
                                ),
                                PopupMenuItem(
                                  value: 'toggle_status',
                                  child: Text(
                                    summary.purchase.status ==
                                            PurchaseStatus.habilitada
                                        ? 'Marcar stock como COMPLETADO'
                                        : 'Rehabilitar stock',
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'pdf',
                                  child: Text('Exportar Reporte PDF'),
                                ),
                                const PopupMenuItem(
                                  value: 'csv',
                                  child: Text('Exportar Reporte CSV/Excel'),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Text(
                                    'Eliminar ingreso de stock (Papelera)',
                                  ),
                                ),
                              ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          _MiniMetric(
                            label: 'Inversión total',
                            value: CurrencyFormatter.formatCents(
                              summary.totalInvestmentCents,
                              hideAmount: hideAmounts,
                            ),
                          ),
                          _MiniMetric(
                            label: 'Efectivo cobrado',
                            value: CurrencyFormatter.formatCents(
                              summary.effectiveRevenueCents,
                              hideAmount: hideAmounts,
                            ),
                          ),
                          _MiniMetric(
                            label: 'Ganancia neta',
                            value: CurrencyFormatter.formatCents(
                              summary.netRealProfitCents,
                              hideAmount: hideAmounts,
                            ),
                          ),
                          _MiniMetric(
                            label: 'Stock',
                            value:
                                '${summary.availableUnits}/${summary.totalUnits} disp.',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: summary.soldProgress,
                          minHeight: 7,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(
                          value: 0,
                          label: Text('Productos (${products.length})'),
                        ),
                        ButtonSegment(
                          value: 1,
                          label: Text('Ventas (${purchaseSales.length})'),
                        ),
                      ],
                      selected: {_subTab},
                      onSelectionChanged: (s) =>
                          setState(() => _subTab = s.first),
                    ),
                  ),
                  if (_subTab == 0) ...[
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: () => showProductFormDialog(
                        context,
                        ref,
                        purchaseId: summary.purchase.id,
                        defaultCategoryId: summary.purchase.categoryId,
                      ),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Producto'),
                    ),
                  ],
                ],
              ),
            ),
            if (_subTab == 0) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Buscar producto por nombre, talla o color...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) => setState(() => _search = v.trim()),
                ),
              ),
              Expanded(
                child: filteredProducts.isEmpty
                    ? Center(
                        child: Text(
                          'No hay productos registrados en este ingreso de stock.',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        itemCount: filteredProducts.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, idx) {
                          final item = filteredProducts[idx];
                          final p = item.product;
                          final imagePaths = ProductImagesCodec.parse(p.imagePath);
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (imagePaths.isNotEmpty) ...[
                                        _ProductThumbGalleryTrigger(
                                          productName: p.name,
                                          imagePaths: imagePaths,
                                        ),
                                        const SizedBox(width: 10),
                                      ],
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    p.name,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleSmall
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 8,
                                                    vertical: 3,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: item.availableQty > 0
                                                        ? scheme
                                                            .primaryContainer
                                                        : scheme
                                                            .surfaceContainerHigh,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      999,
                                                    ),
                                                  ),
                                                  child: Text(
                                                    'Disp: ${item.availableQty}/${p.initialQty}',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${item.categoryName} · ${p.gender}'
                                              '${(p.size?.isNotEmpty ?? false) ? ' · Talla ${p.size}' : ''}'
                                              '${(p.color?.isNotEmpty ?? false) ? ' · ${p.color}' : ''}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color:
                                                        scheme.onSurfaceVariant,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 12,
                                    runSpacing: 4,
                                    children: [
                                      Text(
                                        'Costo: ${CurrencyFormatter.formatCents(p.costPriceCents, hideAmount: hideAmounts)}',
                                        style: const TextStyle(fontSize: 12.5),
                                      ),
                                      Text(
                                        'Venta: ${CurrencyFormatter.formatCents(p.salePriceCents)}',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: scheme.primary,
                                        ),
                                      ),
                                      if (item.soldQty > 0)
                                        Text(
                                          'Vend: ${item.soldQty}',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      if (item.reservedQty > 0)
                                        Text(
                                          'Res: ${item.reservedQty}',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      if (item.adjustedOutQty > 0)
                                        Text(
                                          'Bajas: ${item.adjustedOutQty}',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 4,
                                    children: [
                                      if (item.availableQty > 0)
                                        IconButton(
                                          tooltip: 'Compartir por WhatsApp',
                                          onPressed: () =>
                                              CatalogPdfService.shareSingleProduct(
                                            item: item,
                                            config: config,
                                            media:
                                                ref.read(mediaStorageProvider),
                                          ),
                                          icon: const Icon(
                                            Icons.share_outlined,
                                            size: 20,
                                          ),
                                        ),
                                      IconButton(
                                        tooltip: 'Duplicar producto',
                                        onPressed: () async {
                                          await ref
                                              .read(inventoryRepositoryProvider)
                                              .duplicateProduct(p.id);
                                          ref
                                              .read(dataRevisionProvider
                                                  .notifier)
                                              .bump();
                                        },
                                        icon: const Icon(
                                          Icons.copy_all_outlined,
                                          size: 20,
                                        ),
                                      ),
                                      if (item.availableQty > 0)
                                        IconButton(
                                          tooltip:
                                              'Salida sin venta (Uso propio/Regalo/Merma)',
                                          onPressed: () =>
                                              _openStockAdjustmentDialog(item),
                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                            size: 20,
                                          ),
                                        ),
                                      IconButton(
                                        tooltip: 'Editar',
                                        onPressed: () => showProductFormDialog(
                                          context,
                                          ref,
                                          purchaseId: summary.purchase.id,
                                          defaultCategoryId:
                                              summary.purchase.categoryId,
                                          existing: p,
                                        ),
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Eliminar lógicamente',
                                        onPressed: () => _deleteProduct(item),
                                        icon: Icon(
                                          Icons.delete_outline_rounded,
                                          size: 20,
                                          color: scheme.error,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ] else ...[
              Expanded(
                child: purchaseSales.isEmpty
                    ? Center(
                        child: Text(
                          'Aún no hay ventas asociadas a este ingreso de stock.',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                        itemCount: purchaseSales.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, idx) {
                          final s = purchaseSales[idx];
                          return Card(
                            child: ListTile(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      SaleDetailView(saleId: s.sale.id),
                                ),
                              ),
                              title: Text(
                                '${s.sale.saleCode} · ${s.customer.name}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                '${DateFormatter.formatIsoDate(s.sale.saleDate)} · ${SaleStatus.label(s.sale.status)} · ${DeliveryStatus.label(s.sale.deliveryStatus)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    CurrencyFormatter.formatCents(
                                      s.sale.grandTotalCents,
                                      hideAmount: hideAmounts,
                                    ),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.chevron_right_rounded),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ],
        );

    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: Text(summary.purchase.name)),
      body: SafeArea(child: body),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _ProductThumbGalleryTrigger extends ConsumerWidget {
  const _ProductThumbGalleryTrigger({
    required this.productName,
    required this.imagePaths,
  });

  final String productName;
  final List<String> imagePaths;

  Future<void> _openGallery(BuildContext context, WidgetRef ref) async {
    final media = ref.read(mediaStorageProvider);
    final loaded = <Uint8List>[];
    for (final path in imagePaths) {
      final bytes = await media.readBytes(path);
      if (bytes != null && bytes.isNotEmpty) {
        loaded.add(bytes);
      }
    }
    if (loaded.isEmpty || !context.mounted) return;

    var currentPage = 0;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540, maxHeight: 560),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  automaticallyImplyLeading: false,
                  title: Text(
                    loaded.length > 1
                        ? '$productName (${currentPage + 1}/${loaded.length})'
                        : productName,
                    overflow: TextOverflow.ellipsis,
                  ),
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Expanded(
                  child: PageView.builder(
                    itemCount: loaded.length,
                    onPageChanged: (i) => setModalState(() => currentPage = i),
                    itemBuilder: (_, i) => InteractiveViewer(
                      child: Image.memory(loaded[i], fit: BoxFit.contain),
                    ),
                  ),
                ),
                if (loaded.length > 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        loaded.length,
                        (i) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == currentPage ? 18 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == currentPage
                                ? Theme.of(ctx).colorScheme.primary
                                : Theme.of(ctx).colorScheme.outlineVariant,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final media = ref.watch(mediaStorageProvider);
    final extra = imagePaths.length - 1;

    return FutureBuilder<Uint8List?>(
      future: media.readBytes(imagePaths.first),
      builder: (context, snap) {
        final bytes = snap.data;
        if (bytes == null || bytes.isEmpty) return const SizedBox.shrink();
        return InkWell(
          onTap: () => _openGallery(context, ref),
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.memory(
                  bytes,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                ),
              ),
              if (extra > 0)
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '+$extra',
                      style: TextStyle(
                        color: scheme.onPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
