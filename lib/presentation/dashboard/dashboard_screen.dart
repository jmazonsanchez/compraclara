import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/receipt_and_report_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/inventory_models.dart';

/// Dashboard dinámico filtrado por Compra Habilitada (con opción a consultar
/// compras Completadas), KPIs completos, gráficas offline `fl_chart` y
/// exportación de reporte PDF y CSV/Excel.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int? _selectedPurchaseId;
  bool _includeCompleted = false;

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
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1140
        ? 4
        : (width >= 600 ? 2 : 1);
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
                        : 'Registra un ingreso de stock en la pestaña Stock para ver sus métricas y ganancias aquí.',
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

        final active = selectable
                .where((s) => s.purchase.id == _selectedPurchaseId)
                .firstOrNull ??
            selectable.first;
        _selectedPurchaseId = active.purchase.id;

        final kpis = [
          _DashKpi(
            icon: Icons.savings_outlined,
            title: 'Inversión Total',
            value: CurrencyFormatter.formatCents(
              active.totalInvestmentCents,
              hideAmount: hideAmounts,
            ),
            detail:
                'Mercadería: ${CurrencyFormatter.formatCents(active.merchandiseInvestmentCents, hideAmount: hideAmounts)} + Gastos: ${CurrencyFormatter.formatCents(active.additionalExpensesCents, hideAmount: hideAmounts)}',
          ),
          _DashKpi(
            icon: Icons.attach_money_rounded,
            title: 'Ventas Efectivas',
            value: CurrencyFormatter.formatCents(
              active.effectiveRevenueCents,
              hideAmount: hideAmounts,
            ),
            detail: 'Solo productos cobrados (sin envíos)',
          ),
          _DashKpi(
            icon: Icons.trending_up_rounded,
            title: 'Ganancia Neta',
            value: CurrencyFormatter.formatCents(
              active.netRealProfitCents,
              hideAmount: hideAmounts,
            ),
            detail:
                'Ganado: ${active.earnedProfitPercent.toStringAsFixed(1)}% · Margen: ${active.grossMarginPercent.toStringAsFixed(1)}%',
          ),
          _DashKpi(
            icon: Icons.hourglass_top_rounded,
            title: 'Por Cobrar / Abonos',
            value: CurrencyFormatter.formatCents(
              active.pendingProductsAmountCents,
              hideAmount: hideAmounts,
            ),
            detail:
                'Abonos en caja: ${CurrencyFormatter.formatCents(active.paidInstallmentsCents, hideAmount: hideAmounts)}',
          ),
          _DashKpi(
            icon: Icons.local_shipping_outlined,
            title: 'Envíos (Aparte)',
            value: CurrencyFormatter.formatCents(
              active.shippingTotalCents,
              hideAmount: hideAmounts,
            ),
            detail: 'Adicionales separados de ganancias',
          ),
          _DashKpi(
            icon: Icons.inventory_outlined,
            title: 'Stock Restante',
            value: '${active.availableUnits} / ${active.totalUnits} u.',
            detail:
                'Costo: ${CurrencyFormatter.formatCents(active.remainingStockCostCents, hideAmount: hideAmounts)} · Venta est.: ${CurrencyFormatter.formatCents(active.remainingStockSaleValueCents, hideAmount: hideAmounts)}',
          ),
          _DashKpi(
            icon: Icons.remove_shopping_cart_outlined,
            title: 'Salidas sin venta',
            value: '${active.adjustedOutUnits} u.',
            detail:
                'Costo absorbido: ${CurrencyFormatter.formatCents(active.adjustmentsCostCents, hideAmount: hideAmounts)}',
          ),
          _DashKpi(
            icon: Icons.payments_outlined,
            title: 'Efectivo / Transf.',
            value: CurrencyFormatter.formatCents(
              active.cashCollectedCents + active.transferCollectedCents,
              hideAmount: hideAmounts,
            ),
            detail:
                'Efec: ${CurrencyFormatter.formatCents(active.cashCollectedCents, hideAmount: hideAmounts)} · Transf: ${CurrencyFormatter.formatCents(active.transferCollectedCents, hideAmount: hideAmounts)}',
          ),
        ];

        final recoveryPct = (active.investmentRecoveryProgress * 100).round();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Selector de compra + botones exportar
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: 310,
                            child: DropdownButtonFormField<int>(
                              key: ValueKey(
                                'dash_${active.purchase.id}_${_includeCompleted}_${selectable.length}',
                              ),
                              initialValue: active.purchase.id,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'Ingreso de stock seleccionado',
                                prefixIcon: Icon(Icons.inventory_2_outlined),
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
                          ),
                          FilterChip(
                            label: const Text('Incluir completados'),
                            selected: _includeCompleted,
                            onSelected: (v) =>
                                setState(() => _includeCompleted = v),
                          ),
                          OutlinedButton.icon(
                            onPressed: () =>
                                _exportReport(active, asPdf: true),
                            icon: const Icon(
                              Icons.picture_as_pdf_outlined,
                              size: 18,
                            ),
                            label: const Text('PDF'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () =>
                                _exportReport(active, asPdf: false),
                            icon: const Icon(
                              Icons.table_chart_outlined,
                              size: 18,
                            ),
                            label: const Text('CSV/Excel'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Punto de equilibrio / Recuperación de inversión
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Recuperación de Inversión (Punto de Equilibrio)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '$recoveryPct%',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: scheme.primary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: active.investmentRecoveryProgress,
                              minHeight: 10,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            active.totalInvestmentCents == 0
                                ? 'Agrega productos o gastos adicionales a este ingreso de stock para calcular el punto de equilibrio.'
                                : (active.missingToBreakEvenCents > 0
                                    ? 'Falta ${CurrencyFormatter.formatCents(active.missingToBreakEvenCents, hideAmount: hideAmounts)} en ventas efectivas para recuperar el 100% invertido.'
                                    : '¡Inversión 100% recuperada! Utilidad libre acumulada: ${CurrencyFormatter.formatCents(active.freeProfitOverInvestmentCents, hideAmount: hideAmounts)}'),
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Proyección de Ganancia Total al vender todo el stock + % Ganado
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Ganancia Total Aprox. (al vender todo el stock)',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      CurrencyFormatter.formatCents(
                                        active.projectedTotalProfitCents,
                                        hideAmount: hideAmounts,
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: scheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer
                                      .withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '${active.earnedProfitPercent.toStringAsFixed(1)}%',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: scheme.onPrimaryContainer,
                                          ),
                                    ),
                                    Text(
                                      'ganado',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: scheme.onPrimaryContainer,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: active.earnedProfitProgress,
                              minHeight: 10,
                              color: scheme.tertiary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            active.totalUnits == 0
                                ? 'Agrega productos a este stock para calcular la ganancia total aproximada.'
                                : 'Ganancia neta actual: ${CurrencyFormatter.formatCents(active.netRealProfitCents, hideAmount: hideAmounts)} '
                                    'de ${CurrencyFormatter.formatCents(active.projectedTotalProfitCents, hideAmount: hideAmounts)} aprox. '
                                    '· Venta total est.: ${CurrencyFormatter.formatCents(active.projectedTotalRevenueCents, hideAmount: hideAmounts)} '
                                    '· Rentabilidad est.: ${active.projectedRoiPercent.toStringAsFixed(1)}%',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Grilla KPIs
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = 10.0;
                      final itemW =
                          (constraints.maxWidth - (spacing * (columns - 1))) /
                              columns;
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
                  const SizedBox(height: 14),
                  // Gráficas offline fl_chart
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final chartCols =
                          Responsive.isCompact(context) ? 1 : 2;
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
                            child: _InventoryPieCard(summary: active),
                          ),
                          SizedBox(
                            width: chartW,
                            child: _PaymentAndGenderCard(
                              summary: active,
                              hideAmounts: hideAmounts,
                            ),
                          ),
                        ],
                      );
                    },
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

class _DashKpi extends StatelessWidget {
  const _DashKpi({
    required this.icon,
    required this.title,
    required this.value,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 118),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
              Text(
                value,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                detail,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InventoryPieCard extends StatelessWidget {
  const _InventoryPieCard({required this.summary});

  final PurchaseSummary summary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasUnits = summary.totalUnits > 0;
    final sections = <PieChartSectionData>[
      if (summary.soldUnits > 0)
        PieChartSectionData(
          value: summary.soldUnits.toDouble(),
          color: scheme.primary,
          title: '${summary.soldUnits}',
          radius: 44,
          titleStyle: TextStyle(
            color: scheme.onPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      if (summary.reservedUnits > 0)
        PieChartSectionData(
          value: summary.reservedUnits.toDouble(),
          color: scheme.tertiary,
          title: '${summary.reservedUnits}',
          radius: 44,
          titleStyle: TextStyle(
            color: scheme.onTertiary,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      if (summary.adjustedOutUnits > 0)
        PieChartSectionData(
          value: summary.adjustedOutUnits.toDouble(),
          color: scheme.error,
          title: '${summary.adjustedOutUnits}',
          radius: 44,
          titleStyle: TextStyle(
            color: scheme.onError,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      if (summary.availableUnits > 0)
        PieChartSectionData(
          value: summary.availableUnits.toDouble(),
          color: scheme.surfaceContainerHigh,
          title: '${summary.availableUnits}',
          radius: 44,
          titleStyle: TextStyle(
            color: scheme.onSurface,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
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
              height: 160,
              child: hasUnits
                  ? PieChart(
                      PieChartData(
                        centerSpaceRadius: 34,
                        sectionsSpace: 2,
                        sections: sections,
                      ),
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
                  label: 'Vendidas (${summary.soldUnits})',
                ),
                _LegendDot(
                  color: scheme.tertiary,
                  label: 'Reservadas (${summary.reservedUnits})',
                ),
                _LegendDot(
                  color: scheme.error,
                  label: 'Salidas (${summary.adjustedOutUnits})',
                ),
                _LegendDot(
                  color: scheme.surfaceContainerHigh,
                  label: 'Disponibles (${summary.availableUnits})',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentAndGenderCard extends StatelessWidget {
  const _PaymentAndGenderCard({
    required this.summary,
    required this.hideAmounts,
  });

  final PurchaseSummary summary;
  final bool hideAmounts;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final totalPay =
        summary.cashCollectedCents + summary.transferCollectedCents;
    final cashPct =
        totalPay > 0 ? summary.cashCollectedCents / totalPay : 0.0;
    final transferPct =
        totalPay > 0 ? summary.transferCollectedCents / totalPay : 0.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Método de Pago y Género',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            _BarRow(
              label: 'Efectivo (${summary.cashCount})',
              value: CurrencyFormatter.formatCents(
                summary.cashCollectedCents,
                hideAmount: hideAmounts,
              ),
              progress: cashPct,
              color: scheme.tertiary,
            ),
            const SizedBox(height: 8),
            _BarRow(
              label: 'Transferencia (${summary.transferCount})',
              value: CurrencyFormatter.formatCents(
                summary.transferCollectedCents,
                hideAmount: hideAmounts,
              ),
              progress: transferPct,
              color: scheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Unidades vendidas por género',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  label: Text(
                    'Mujer: ${summary.genderBreakdown[ProductGender.mujer] ?? 0}',
                  ),
                ),
                Chip(
                  label: Text(
                    'Hombre: ${summary.genderBreakdown[ProductGender.hombre] ?? 0}',
                  ),
                ),
                Chip(
                  label: Text(
                    'Unisex: ${summary.genderBreakdown[ProductGender.unisex] ?? 0}',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
  });

  final String label;
  final String value;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12.5)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            color: color,
          ),
        ),
      ],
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
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
