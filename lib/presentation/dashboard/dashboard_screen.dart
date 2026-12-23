import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/receipt_and_report_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/dashboard_analytics.dart';
import '../../domain/models/inventory_models.dart';

/// Dashboard ejecutivo con visión General (todos los stocks) y Por Stock,
/// 4 KPIs esenciales, 4 gráficas offline `fl_chart` y desglose desplegable.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _byStockMode = false;
  int? _selectedPurchaseId;
  bool _includeCompleted = false;
  DashboardRange _trendRange = DashboardRange.months3;

  Future<void> _exportReport(
    PurchaseSummary summary, {
    required bool asPdf,
  }) async {
    final products = await ref
        .read(inventoryRepositoryProvider)
        .getProductsWithStock(purchaseId: summary.purchase.id);
    final sales = await ref
        .read(salesRepositoryProvider)
        .getSalesWithDetails(purchaseIdFilter: summary.purchase.id);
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
              name: 'Dashboard_Compra_${summary.purchase.sequenceNumber}.pdf',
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
              name: 'Dashboard_Compra_${summary.purchase.sequenceNumber}.csv',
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
    final allSales =
        ref.watch(allSalesDetailsProvider).asData?.value ?? const [];
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final width = MediaQuery.sizeOf(context).width;
    final kpiCols = width >= 1040 ? 4 : 2;
    final scheme = Theme.of(context).colorScheme;

    return summariesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error en Dashboard: $e')),
      data: (all) {
        final selectable = all.where((s) {
          if (_includeCompleted) {
            return s.purchase.status == PurchaseStatus.habilitada ||
                s.purchase.status == PurchaseStatus.completada;
          }
          return s.purchase.status == PurchaseStatus.habilitada;
        }).toList();

        if (selectable.isEmpty) {
          final completedCount = all
              .where((s) => s.purchase.status == PurchaseStatus.completada)
              .length;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.pie_chart_outline_rounded,
                    size: 56,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    completedCount > 0
                        ? 'Todos tus ingresos de stock están completados'
                        : 'No hay ingresos de stock habilitados para analizar',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    completedCount > 0
                        ? 'Tienes $completedCount ingreso(s) de stock completado(s). Activa el filtro para consultar sus resultados finales.'
                        : 'Registra un ingreso de stock en la pestaña Stock para ver tus métricas y gráficas aquí.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                  if (completedCount > 0) ...[
                    const SizedBox(height: 14),
                    FilledButton.tonalIcon(
                      onPressed: () => setState(() => _includeCompleted = true),
                      icon: const Icon(Icons.history_rounded),
                      label: Text('Ver stocks completados ($completedCount)'),
                    ),
                  ],
                ],
              ),
            ),
          );
        }

        final selectedStock = selectable
                .where((s) => s.purchase.id == _selectedPurchaseId)
                .firstOrNull ??
            selectable.first;
        _selectedPurchaseId = selectedStock.purchase.id;

        final scopeSummaries =
            _byStockMode ? [selectedStock] : selectable;

        final analytics = DashboardAnalyticsBuilder.build(
          includedSummaries: scopeSummaries,
          allSales: allSales,
          range: _trendRange,
        );
        final ov = analytics.overview;
        final health = analytics.collectionHealth;
        final recoveryPct = (ov.investmentRecoveryProgress * 100).round();

        final pendingHint = health.overdueCount > 0
            ? '${health.overdueCount} vencido(s) · ${health.pendingSalesCount} cobro(s)'
            : (health.todayCount > 0
                ? '${health.todayCount} para hoy · ${health.pendingSalesCount} cobro(s)'
                : (health.pendingSalesCount > 0
                    ? '${health.pendingSalesCount} cobro(s) al día'
                    : 'Sin cobros pendientes'));

        final kpis = [
          _ExecutiveKpiCard(
            icon: Icons.attach_money_rounded,
            title: 'Ventas Efectivas',
            value: CurrencyFormatter.formatCents(
              ov.effectiveRevenueCents,
              hideAmount: hideAmounts,
            ),
            subtitle: '${ov.soldUnits} u. vendidas',
            accentColor: scheme.primary,
          ),
          _ExecutiveKpiCard(
            icon: Icons.trending_up_rounded,
            title: 'Ganancia Neta',
            value: CurrencyFormatter.formatCents(
              ov.netRealProfitCents,
              hideAmount: hideAmounts,
            ),
            subtitle:
                'Meta aprox: ${CurrencyFormatter.formatCents(ov.projectedTotalProfitCents, hideAmount: hideAmounts)}',
            badgeText: '${ov.earnedProfitPercent.toStringAsFixed(1)}%',
            accentColor: scheme.tertiary,
          ),
          _ExecutiveKpiCard(
            icon: Icons.request_quote_outlined,
            title: 'Por Cobrar',
            value: CurrencyFormatter.formatCents(
              health.totalPendingCents,
              hideAmount: hideAmounts,
            ),
            subtitle: pendingHint,
            badgeText: health.overdueCount > 0
                ? '${health.overdueCount} venc.'
                : null,
            badgeError: health.overdueCount > 0,
            accentColor: health.overdueCount > 0
                ? scheme.error
                : scheme.secondary,
            onTap: () => ref.read(navIndexProvider.notifier).setIndex(3),
          ),
          _ExecutiveKpiCard(
            icon: Icons.savings_outlined,
            title: 'Inversión Total',
            value: CurrencyFormatter.formatCents(
              ov.totalInvestmentCents,
              hideAmount: hideAmounts,
            ),
            subtitle:
                'Disp: ${ov.availableUnits}/${ov.totalUnits} u. · ${ov.stocksCount} stock(s)',
            accentColor: scheme.primary,
          ),
        ];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Selector de modo (General vs Por Stock) + filtro completados
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              SegmentedButton<bool>(
                                showSelectedIcon: false,
                                segments: const [
                                  ButtonSegment(
                                    value: false,
                                    icon: Icon(
                                      Icons.dashboard_outlined,
                                      size: 17,
                                    ),
                                    label: Text('General'),
                                  ),
                                  ButtonSegment(
                                    value: true,
                                    icon: Icon(
                                      Icons.inventory_2_outlined,
                                      size: 17,
                                    ),
                                    label: Text('Por Stock'),
                                  ),
                                ],
                                selected: {_byStockMode},
                                onSelectionChanged: (v) =>
                                    setState(() => _byStockMode = v.first),
                              ),
                              FilterChip(
                                label: const Text('Incluir completados'),
                                selected: _includeCompleted,
                                onSelected: (v) =>
                                    setState(() => _includeCompleted = v),
                              ),
                            ],
                          ),
                          if (_byStockMode) ...[
                            const SizedBox(height: 10),
                            DropdownButtonFormField<int>(
                              key: ValueKey(
                                'dash_${selectedStock.purchase.id}_${_includeCompleted}_${selectable.length}',
                              ),
                              initialValue: selectedStock.purchase.id,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'Ingreso de stock',
                                prefixIcon: Icon(Icons.inventory_2_outlined),
                                isDense: true,
                              ),
                              items: [
                                for (final s in selectable)
                                  DropdownMenuItem(
                                    value: s.purchase.id,
                                    child: Text(
                                      s.purchase.name,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ],
                              onChanged: (v) =>
                                  setState(() => _selectedPurchaseId = v),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. Solo 4 KPIs esenciales en grilla 2×2 (4×1 en pantallas amplias)
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = 10.0;
                      final itemW =
                          (constraints.maxWidth - (spacing * (kpiCols - 1))) /
                              kpiCols;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final card in kpis)
                            SizedBox(width: itemW, child: card),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  // 3. Tarjeta compacta de Avance Financiero (2 barras limpias)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CompactProgressRow(
                            label: 'Recuperación de inversión',
                            trailing: '$recoveryPct%',
                            progress: ov.investmentRecoveryProgress,
                            color: scheme.primary,
                            hint: ov.totalInvestmentCents == 0
                                ? 'Agrega productos o gastos adicionales para calcular el punto de equilibrio.'
                                : (ov.missingToBreakEvenCents > 0
                                    ? 'Falta ${CurrencyFormatter.formatCents(ov.missingToBreakEvenCents, hideAmount: hideAmounts)} para cubrir el 100%'
                                    : '¡100% recuperada! Utilidad libre: ${CurrencyFormatter.formatCents(ov.freeProfitOverInvestmentCents, hideAmount: hideAmounts)}'),
                          ),
                          const SizedBox(height: 12),
                          _CompactProgressRow(
                            label: 'Ganancia lograda vs. proyectada',
                            trailing:
                                '${ov.earnedProfitPercent.toStringAsFixed(1)}% ganado',
                            progress: ov.earnedProfitProgress,
                            color: scheme.tertiary,
                            hint:
                                '${CurrencyFormatter.formatCents(ov.netRealProfitCents, hideAmount: hideAmounts)} de ${CurrencyFormatter.formatCents(ov.projectedTotalProfitCents, hideAmount: hideAmounts)} aprox. · ROI est. ${ov.projectedRoiPercent.toStringAsFixed(0)}%',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 4. Cuatro gráficas visuales offline fl_chart
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final chartCols = Responsive.isCompact(context) ? 1 : 2;
                      const spacing = 12.0;
                      final chartW = (constraints.maxWidth -
                              (spacing * (chartCols - 1))) /
                          chartCols;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          SizedBox(
                            width: chartW,
                            child: _SalesAndCollectionsTrendCard(
                              buckets: analytics.trendBuckets,
                              totalSalesCents: analytics.trendTotalSalesCents,
                              totalCollectedCents:
                                  analytics.trendTotalCollectedCents,
                              range: _trendRange,
                              hideAmounts: hideAmounts,
                              onRangeChanged: (r) =>
                                  setState(() => _trendRange = r),
                            ),
                          ),
                          SizedBox(
                            width: chartW,
                            child: _byStockMode
                                ? _SingleStockPerformanceCard(
                                    summary: selectedStock,
                                    hideAmounts: hideAmounts,
                                  )
                                : _StocksComparisonCard(
                                    stocks: analytics.stockComparison,
                                    hideAmounts: hideAmounts,
                                    onSelectStock: (id) => setState(() {
                                      _selectedPurchaseId = id;
                                      _byStockMode = true;
                                    }),
                                  ),
                          ),
                          SizedBox(
                            width: chartW,
                            child: _CollectionHealthDonutCard(
                              health: health,
                              hideAmounts: hideAmounts,
                            ),
                          ),
                          SizedBox(
                            width: chartW,
                            child: _InventoryDonutCard(overview: ov),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),

                  // 5. Desglose detallado desplegable (cerrado por defecto) + Exportación
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: ExpansionTile(
                      leading: Icon(
                        Icons.analytics_outlined,
                        color: scheme.primary,
                      ),
                      title: const Text(
                        'Ver desglose detallado y reportes',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        _byStockMode
                            ? 'Detalle contable de ${selectedStock.purchase.name} y exportación PDF/CSV'
                            : 'Envíos aparte, mercadería, gastos, género y métricas completas',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        const Divider(height: 1),
                        const SizedBox(height: 10),
                        _MetricRow(
                          'Inversión en mercadería',
                          CurrencyFormatter.formatCents(
                            ov.merchandiseInvestmentCents,
                            hideAmount: hideAmounts,
                          ),
                        ),
                        _MetricRow(
                          'Gastos adicionales de stock',
                          CurrencyFormatter.formatCents(
                            ov.additionalExpensesCents,
                            hideAmount: hideAmounts,
                          ),
                        ),
                        _MetricRow(
                          'Venta total estimada (100% stock)',
                          CurrencyFormatter.formatCents(
                            ov.projectedTotalRevenueCents,
                            hideAmount: hideAmounts,
                          ),
                        ),
                        _MetricRow(
                          'Margen bruto / ROI proyectado',
                          '${ov.grossMarginPercent.toStringAsFixed(1)}% · ${ov.projectedRoiPercent.toStringAsFixed(1)}%',
                        ),
                        _MetricRow(
                          'Abonos recibidos en caja',
                          CurrencyFormatter.formatCents(
                            ov.paidInstallmentsCents,
                            hideAmount: hideAmounts,
                          ),
                        ),
                        _MetricRow(
                          'Envíos a domicilio (aparte)',
                          CurrencyFormatter.formatCents(
                            ov.shippingTotalCents,
                            hideAmount: hideAmounts,
                          ),
                        ),
                        _MetricRow(
                          'Stock restante (costo / venta est.)',
                          '${CurrencyFormatter.formatCents(ov.remainingStockCostCents, hideAmount: hideAmounts)} / ${CurrencyFormatter.formatCents(ov.remainingStockSaleValueCents, hideAmount: hideAmounts)}',
                        ),
                        _MetricRow(
                          'Salidas sin venta',
                          '${ov.adjustedOutUnits} u. (${CurrencyFormatter.formatCents(ov.adjustmentsCostCents, hideAmount: hideAmounts)})',
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              Chip(
                                label: Text(
                                  'Mujer: ${ov.genderBreakdown[ProductGender.mujer] ?? 0} u.',
                                ),
                              ),
                              Chip(
                                label: Text(
                                  'Hombre: ${ov.genderBreakdown[ProductGender.hombre] ?? 0} u.',
                                ),
                              ),
                              Chip(
                                label: Text(
                                  'Unisex: ${ov.genderBreakdown[ProductGender.unisex] ?? 0} u.',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (_byStockMode)
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              OutlinedButton.icon(
                                onPressed: () =>
                                    _exportReport(selectedStock, asPdf: true),
                                icon: const Icon(
                                  Icons.picture_as_pdf_outlined,
                                  size: 18,
                                ),
                                label: const Text('Exportar PDF'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () =>
                                    _exportReport(selectedStock, asPdf: false),
                                icon: const Icon(
                                  Icons.table_chart_outlined,
                                  size: 18,
                                ),
                                label: const Text('Exportar CSV/Excel'),
                              ),
                            ],
                          )
                        else
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: () =>
                                  setState(() => _byStockMode = true),
                              icon: const Icon(
                                Icons.picture_as_pdf_outlined,
                                size: 18,
                              ),
                              label: const Text(
                                'Cambiar a "Por Stock" para exportar reporte PDF / CSV',
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ExecutiveKpiCard extends StatelessWidget {
  const _ExecutiveKpiCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.accentColor,
    this.badgeText,
    this.badgeError = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color accentColor;
  final String? badgeText;
  final bool badgeError;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 108),
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 17, color: accentColor),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    if (badgeText != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: badgeError
                              ? scheme.errorContainer
                              : scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          badgeText!,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: badgeError
                                ? scheme.onErrorContainer
                                : scheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CompactProgressRow extends StatelessWidget {
  const _CompactProgressRow({
    required this.label,
    required this.trailing,
    required this.progress,
    required this.color,
    required this.hint,
  });

  final String label;
  final String trailing;
  final double progress;
  final Color color;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              trailing,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: color,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          hint,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// Gráfica 1: Evolución de Ventas vs. Cobros reales en el tiempo (`7d`, `30d`, `3m`, `6m`).
class _SalesAndCollectionsTrendCard extends StatelessWidget {
  const _SalesAndCollectionsTrendCard({
    required this.buckets,
    required this.totalSalesCents,
    required this.totalCollectedCents,
    required this.range,
    required this.hideAmounts,
    required this.onRangeChanged,
  });

  final List<TrendBucket> buckets;
  final int totalSalesCents;
  final int totalCollectedCents;
  final DashboardRange range;
  final bool hideAmounts;
  final ValueChanged<DashboardRange> onRangeChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final maxValCents = buckets.fold<int>(
      0,
      (m, b) => math.max(m, math.max(b.salesCents, b.collectedCents)),
    );
    final hasData = maxValCents > 0;
    final maxY = hasData ? (maxValCents / 100.0) * 1.22 : 100.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ventas vs. Cobros',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  range.longLabel,
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final r in DashboardRange.values)
                  ChoiceChip(
                    visualDensity: VisualDensity.compact,
                    label: Text(r.shortLabel),
                    selected: range == r,
                    onSelected: (_) => onRangeChanged(r),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 185,
              child: hasData
                  ? BarChart(
                      BarChartData(
                        maxY: maxY,
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: maxY / 4,
                          getDrawingHorizontalLine: (_) => FlLine(
                            color: scheme.outlineVariant.withValues(alpha: 0.35),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, _, rod, rodIndex) {
                              final label = rodIndex == 0 ? 'Ventas' : 'Cobros';
                              final val = hideAmounts
                                  ? r'$••••'
                                  : '\$${rod.toY.toStringAsFixed(2)}';
                              return BarTooltipItem(
                                '$label\n$val',
                                TextStyle(
                                  color: scheme.onInverseSurface,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 44,
                              getTitlesWidget: (val, _) {
                                if (hideAmounts) return const SizedBox.shrink();
                                return Text(
                                  _compactDollars(val),
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                );
                              },
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (val, _) {
                                final idx = val.toInt();
                                if (idx < 0 || idx >= buckets.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    buckets[idx].label,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: [
                          for (var i = 0; i < buckets.length; i++)
                            BarChartGroupData(
                              x: i,
                              barsSpace: 4,
                              barRods: [
                                BarChartRodData(
                                  toY: buckets[i].salesCents / 100.0,
                                  color: scheme.primary,
                                  width: buckets.length <= 4 ? 16 : 10,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(5),
                                  ),
                                ),
                                BarChartRodData(
                                  toY: buckets[i].collectedCents / 100.0,
                                  color: scheme.tertiary,
                                  width: buckets.length <= 4 ? 16 : 10,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(5),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    )
                  : Center(
                      child: Text(
                        'Sin ventas ni cobros en ${range.longLabel.toLowerCase()}',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                _LegendDot(
                  color: scheme.primary,
                  label:
                      'Ventas (${CurrencyFormatter.formatCents(totalSalesCents, hideAmount: hideAmounts)})',
                ),
                _LegendDot(
                  color: scheme.tertiary,
                  label:
                      'Cobros (${CurrencyFormatter.formatCents(totalCollectedCents, hideAmount: hideAmounts)})',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Gráfica 2A (Vista General): Comparativa por Stock (Invertido vs. Vendido vs. Ganancia).
class _StocksComparisonCard extends StatelessWidget {
  const _StocksComparisonCard({
    required this.stocks,
    required this.hideAmounts,
    required this.onSelectStock,
  });

  final List<PurchaseSummary> stocks;
  final bool hideAmounts;
  final ValueChanged<int> onSelectStock;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final maxCents = stocks.fold<int>(
      0,
      (m, s) => math.max(
        m,
        math.max(
          s.totalInvestmentCents,
          math.max(s.effectiveRevenueCents, math.max(0, s.netRealProfitCents)),
        ),
      ),
    );
    final hasData = stocks.isNotEmpty && maxCents > 0;
    final maxY = hasData ? (maxCents / 100.0) * 1.22 : 100.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Comparativa por Stock',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '${stocks.length} lote(s)',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 185,
              child: hasData
                  ? BarChart(
                      BarChartData(
                        maxY: maxY,
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: maxY / 4,
                          getDrawingHorizontalLine: (_) => FlLine(
                            color: scheme.outlineVariant.withValues(alpha: 0.35),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, _, rod, rodIndex) {
                              final label = switch (rodIndex) {
                                0 => 'Invertido',
                                1 => 'Ventas',
                                _ => 'Ganancia',
                              };
                              final val = hideAmounts
                                  ? r'$••••'
                                  : '\$${rod.toY.toStringAsFixed(2)}';
                              return BarTooltipItem(
                                '$label\n$val',
                                TextStyle(
                                  color: scheme.onInverseSurface,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 44,
                              getTitlesWidget: (val, _) {
                                if (hideAmounts) return const SizedBox.shrink();
                                return Text(
                                  _compactDollars(val),
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                );
                              },
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (val, _) {
                                final idx = val.toInt();
                                if (idx < 0 || idx >= stocks.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    'S${stocks[idx].purchase.sequenceNumber}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: [
                          for (var i = 0; i < stocks.length; i++)
                            BarChartGroupData(
                              x: i,
                              barsSpace: 3,
                              barRods: [
                                BarChartRodData(
                                  toY: stocks[i].totalInvestmentCents / 100.0,
                                  color: scheme.secondary,
                                  width: stocks.length <= 3 ? 13 : 8,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                                BarChartRodData(
                                  toY: stocks[i].effectiveRevenueCents / 100.0,
                                  color: scheme.primary,
                                  width: stocks.length <= 3 ? 13 : 8,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                                BarChartRodData(
                                  toY: math.max(
                                        0,
                                        stocks[i].netRealProfitCents,
                                      ) /
                                      100.0,
                                  color: scheme.tertiary,
                                  width: stocks.length <= 3 ? 13 : 8,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    )
                  : Center(
                      child: Text(
                        'Agrega productos a tus stocks para compararlos',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                _LegendDot(color: scheme.secondary, label: 'Invertido'),
                _LegendDot(color: scheme.primary, label: 'Ventas'),
                _LegendDot(color: scheme.tertiary, label: 'Ganancia neta'),
              ],
            ),
            if (stocks.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final s in stocks)
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        'S${s.purchase.sequenceNumber} · ${s.categoryName} (${s.earnedProfitPercent.toStringAsFixed(0)}%)',
                        style: const TextStyle(fontSize: 11.5),
                      ),
                      onPressed: () => onSelectStock(s.purchase.id),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Gráfica 2B (Vista Por Stock): Barras financieras del stock seleccionado.
class _SingleStockPerformanceCard extends StatelessWidget {
  const _SingleStockPerformanceCard({
    required this.summary,
    required this.hideAmounts,
  });

  final PurchaseSummary summary;
  final bool hideAmounts;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = [
      ('Inversión', summary.totalInvestmentCents, scheme.secondary),
      ('Ventas', summary.effectiveRevenueCents, scheme.primary),
      (
        'Ganancia',
        math.max(0, summary.netRealProfitCents),
        scheme.tertiary,
      ),
      (
        'Meta',
        math.max(0, summary.projectedTotalProfitCents),
        scheme.primary.withValues(alpha: 0.45),
      ),
    ];
    final maxCents = items.fold<int>(0, (m, e) => math.max(m, e.$2));
    final maxY = maxCents > 0 ? (maxCents / 100.0) * 1.22 : 100.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Balance del Stock',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 185,
              child: maxCents > 0
                  ? BarChart(
                      BarChartData(
                        maxY: maxY,
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: maxY / 4,
                          getDrawingHorizontalLine: (_) => FlLine(
                            color: scheme.outlineVariant.withValues(alpha: 0.35),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, _, rod, _) {
                              final label = items[group.x].$1;
                              final val = hideAmounts
                                  ? r'$••••'
                                  : '\$${rod.toY.toStringAsFixed(2)}';
                              return BarTooltipItem(
                                '$label\n$val',
                                TextStyle(
                                  color: scheme.onInverseSurface,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 44,
                              getTitlesWidget: (val, _) {
                                if (hideAmounts) return const SizedBox.shrink();
                                return Text(
                                  _compactDollars(val),
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                );
                              },
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (val, _) {
                                final idx = val.toInt();
                                if (idx < 0 || idx >= items.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    items[idx].$1,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: [
                          for (var i = 0; i < items.length; i++)
                            BarChartGroupData(
                              x: i,
                              barRods: [
                                BarChartRodData(
                                  toY: items[i].$2 / 100.0,
                                  color: items[i].$3,
                                  width: 24,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    )
                  : Center(
                      child: Text(
                        'Sin datos financieros aún',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ),
            ),
            const SizedBox(height: 10),
            Text(
              'Comparación directa entre inversión total, ventas efectivas, ganancia real y ganancia meta.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

/// Gráfica 3: Salud de Cobros y Caja (Donut con % cobrado en el centro).
class _CollectionHealthDonutCard extends StatelessWidget {
  const _CollectionHealthDonutCard({
    required this.health,
    required this.hideAmounts,
  });

  final CollectionHealthBreakdown health;
  final bool hideAmounts;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasData = health.totalTrackedCents > 0;
    final sections = <PieChartSectionData>[
      if (health.cashCollectedCents > 0)
        PieChartSectionData(
          value: health.cashCollectedCents.toDouble(),
          color: scheme.tertiary,
          showTitle: false,
          radius: 30,
        ),
      if (health.transferCollectedCents > 0)
        PieChartSectionData(
          value: health.transferCollectedCents.toDouble(),
          color: scheme.primary,
          showTitle: false,
          radius: 30,
        ),
      if (health.pendingOnTimeCents > 0)
        PieChartSectionData(
          value: health.pendingOnTimeCents.toDouble(),
          color: scheme.secondary,
          showTitle: false,
          radius: 30,
        ),
      if (health.overdueCents > 0)
        PieChartSectionData(
          value: health.overdueCents.toDouble(),
          color: scheme.error,
          showTitle: false,
          radius: 30,
        ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Salud de Cobros y Caja',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 165,
              child: hasData
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            centerSpaceRadius: 46,
                            sectionsSpace: 2,
                            sections: sections,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${health.collectionRatePercent.toStringAsFixed(0)}%',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              'cobrado',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Center(
                      child: Text(
                        'Sin cobros ni pagos registrados',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                _LegendDot(
                  color: scheme.tertiary,
                  label:
                      'Efectivo (${CurrencyFormatter.formatCents(health.cashCollectedCents, hideAmount: hideAmounts)})',
                ),
                _LegendDot(
                  color: scheme.primary,
                  label:
                      'Transferencia (${CurrencyFormatter.formatCents(health.transferCollectedCents, hideAmount: hideAmounts)})',
                ),
                _LegendDot(
                  color: scheme.secondary,
                  label:
                      'Al día (${CurrencyFormatter.formatCents(health.pendingOnTimeCents, hideAmount: hideAmounts)})',
                ),
                _LegendDot(
                  color: scheme.error,
                  label:
                      'Vencido (${CurrencyFormatter.formatCents(health.overdueCents, hideAmount: hideAmounts)})',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Gráfica 4: Avance de Inventario (Donut con % vendido en el centro).
class _InventoryDonutCard extends StatelessWidget {
  const _InventoryDonutCard({required this.overview});

  final DashboardOverview overview;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasUnits = overview.totalUnits > 0;
    final soldPct = (overview.soldProgress * 100).round();

    final sections = <PieChartSectionData>[
      if (overview.soldUnits > 0)
        PieChartSectionData(
          value: overview.soldUnits.toDouble(),
          color: scheme.primary,
          showTitle: false,
          radius: 30,
        ),
      if (overview.reservedUnits > 0)
        PieChartSectionData(
          value: overview.reservedUnits.toDouble(),
          color: scheme.tertiary,
          showTitle: false,
          radius: 30,
        ),
      if (overview.adjustedOutUnits > 0)
        PieChartSectionData(
          value: overview.adjustedOutUnits.toDouble(),
          color: scheme.error,
          showTitle: false,
          radius: 30,
        ),
      if (overview.availableUnits > 0)
        PieChartSectionData(
          value: overview.availableUnits.toDouble(),
          color: scheme.surfaceContainerHigh,
          showTitle: false,
          radius: 30,
        ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Avance de Inventario',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 165,
              child: hasUnits
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            centerSpaceRadius: 46,
                            sectionsSpace: 2,
                            sections: sections,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$soldPct%',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              'vendido',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Center(
                      child: Text(
                        'Sin unidades registradas',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                _LegendDot(
                  color: scheme.primary,
                  label: 'Vendidas (${overview.soldUnits})',
                ),
                _LegendDot(
                  color: scheme.tertiary,
                  label: 'Reservadas (${overview.reservedUnits})',
                ),
                _LegendDot(
                  color: scheme.surfaceContainerHigh,
                  label: 'Disponibles (${overview.availableUnits})',
                ),
                _LegendDot(
                  color: scheme.error,
                  label: 'Salidas (${overview.adjustedOutUnits})',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

String _compactDollars(double value) {
  if (value >= 1000) {
    return '\$${(value / 1000).toStringAsFixed(1)}k';
  }
  return '\$${value.round()}';
}
