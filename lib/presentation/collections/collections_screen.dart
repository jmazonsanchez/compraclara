import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/sales_models.dart';
import '../sales/sale_detail_screen.dart';

/// Módulo Cobros: muestra todos los cobros pendientes (diferidos y pago único pendiente)
/// ordenados por fecha de cobro más cercana (1 fila por venta).
/// En Tablet Horizontal (`>= 900dp`) usa vista Maestro-Detalle.
class CollectionsScreen extends ConsumerStatefulWidget {
  const CollectionsScreen({super.key});

  @override
  ConsumerState<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends ConsumerState<CollectionsScreen> {
  String _filter = 'TODOS';
  String _search = '';
  int? _selectedSaleId;

  @override
  Widget build(BuildContext context) {
    final salesAsync = ref.watch(allSalesDetailsProvider);
    final allTemplates =
        ref.watch(messageTemplatesProvider).asData?.value ?? const [];
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final isExpanded = Responsive.isExpanded(context);
    final scheme = Theme.of(context).colorScheme;

    final hasCobrosTemplates = allTemplates.any(
      (t) =>
          t.isActive &&
          TemplateModule.matches(t.targetModule, TemplateModule.cobros),
    );

    return salesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error cargando cobros: $e')),
      data: (allSales) {
        final now = DateTime.now();
        final pendingAll = allSales
            .where((s) => s.hasPendingCollection)
            .toList()
          ..sort(SaleWithDetails.compareByClosestCollectionDate);

        final totalPendingCents = pendingAll.fold<int>(
          0,
          (sum, item) => sum + item.sale.balanceDueCents,
        );
        final overdueCount = pendingAll
            .where((s) => s.collectionUrgencyAt(now) == CollectionUrgency.overdue)
            .length;
        final todayCount = pendingAll
            .where((s) => s.collectionUrgencyAt(now) == CollectionUrgency.today)
            .length;

        final filtered = pendingAll.where((item) {
          switch (_filter) {
            case 'URGENTES':
              if (item.collectionUrgencyAt(now) == CollectionUrgency.upcoming) {
                return false;
              }
            case 'DIFERIDOS':
              if (!item.sale.isInstallment) return false;
            case 'PAGO_UNICO':
              if (!item.isSinglePaymentPending) return false;
          }
          if (_search.isNotEmpty) {
            final q = _search.toLowerCase();
            if (!item.customer.name.toLowerCase().contains(q) &&
                !item.sale.saleCode.toLowerCase().contains(q)) {
              return false;
            }
          }
          return true;
        }).toList();

        if (isExpanded &&
            filtered.isNotEmpty &&
            (_selectedSaleId == null ||
                !filtered.any((f) => f.sale.id == _selectedSaleId))) {
          _selectedSaleId = filtered.first.sale.id;
        }
        if (filtered.isEmpty) {
          _selectedSaleId = null;
        }

        final listPane = Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Resumen rápido de cobros pendientes
                  Card(
                    color: scheme.primaryContainer.withValues(alpha: 0.35),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Total pendiente por cobrar',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  CurrencyFormatter.formatCents(
                                    totalPendingCents,
                                    hideAmount: hideAmounts,
                                  ),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                              ],
                            ),
                          ),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            alignment: WrapAlignment.end,
                            children: [
                              if (overdueCount > 0)
                                _SummaryPill(
                                  label: '$overdueCount venc.',
                                  bg: scheme.errorContainer,
                                  fg: scheme.onErrorContainer,
                                ),
                              if (todayCount > 0)
                                _SummaryPill(
                                  label: '$todayCount hoy',
                                  bg: scheme.primaryContainer,
                                  fg: scheme.onPrimaryContainer,
                                ),
                              _SummaryPill(
                                label: '${pendingAll.length} cobro(s)',
                                bg: scheme.secondaryContainer,
                                fg: scheme.onSecondaryContainer,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Buscar cliente o código de venta...',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                    onChanged: (v) => setState(() => _search = v.trim()),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final f in const [
                          ('TODOS', 'Todos'),
                          ('URGENTES', 'Vencidos y Hoy'),
                          ('DIFERIDOS', 'Diferidos'),
                          ('PAGO_UNICO', 'Pago único'),
                        ])
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ChoiceChip(
                              label: Text(f.$2),
                              selected: _filter == f.$1,
                              onSelected: (_) =>
                                  setState(() => _filter = f.$1),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle_outline_rounded,
                              size: 52,
                              color: scheme.primary,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              pendingAll.isEmpty
                                  ? '¡Al día! No tienes cobros pendientes'
                                  : 'No hay cobros con este filtro',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              pendingAll.isEmpty
                                  ? 'Cuando registres una venta pendiente o en diferidos aparecerá aquí ordenada por fecha.'
                                  : 'Prueba seleccionando otro filtro o borrando la búsqueda.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, idx) {
                        final item = filtered[idx];
                        final s = item.sale;
                        final selected = isExpanded && _selectedSaleId == s.id;
                        final urgency = item.collectionUrgencyAt(now);
                        final daysDiff = item.daysUntilCollectionAt(now);
                        final nextInst = item.nextPendingInstallment;
                        final nextAmount = item.nextCollectionAmountCents;

                        final (
                          String urgencyLabel,
                          Color badgeBg,
                          Color badgeFg,
                        ) = switch (urgency) {
                          CollectionUrgency.overdue => (
                              'Vencido (${daysDiff.abs()} d)',
                              scheme.errorContainer,
                              scheme.onErrorContainer,
                            ),
                          CollectionUrgency.today => (
                              'Cobrar hoy',
                              scheme.primaryContainer,
                              scheme.onPrimaryContainer,
                            ),
                          CollectionUrgency.upcoming => (
                              daysDiff == 1 ? 'Mañana' : 'En $daysDiff días',
                              scheme.surfaceContainerHighest,
                              scheme.onSurfaceVariant,
                            ),
                        };

                        final dueDateText = DateFormatter.formatIsoDate(
                          item.effectiveCollectionDateIso,
                        );
                        final typeHint = nextInst != null
                            ? 'Cuota ${nextInst.installmentNumber}/${item.installments.length}'
                            : (s.isInstallment ? 'Abonos' : 'Pago único');

                        return Card(
                          color: selected
                              ? scheme.primaryContainer.withValues(alpha: 0.35)
                              : null,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              if (isExpanded) {
                                setState(() => _selectedSaleId = s.id);
                              } else {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SaleDetailView(
                                      saleId: s.id,
                                      contextMode:
                                          SaleDetailContext.collections,
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                item.customer.name,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              s.saleCode,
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
                                        const SizedBox(height: 5),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.event_outlined,
                                              size: 14,
                                              color: scheme.onSurfaceVariant,
                                            ),
                                            Text(
                                              dueDateText,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            _SummaryPill(
                                              label: urgencyLabel,
                                              bg: badgeBg,
                                              fg: badgeFg,
                                            ),
                                            Text(
                                              '· $typeHint',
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
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        CurrencyFormatter.formatCents(
                                          s.balanceDueCents,
                                          hideAmount: hideAmounts,
                                        ),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              color: scheme.primary,
                                            ),
                                      ),
                                      if (nextAmount < s.balanceDueCents)
                                        Text(
                                          'Cuota: ${CurrencyFormatter.formatCents(nextAmount, hideAmount: hideAmounts)}',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            color: scheme.onSurfaceVariant,
                                          ),
                                        ),
                                    ],
                                  ),
                                  if (hasCobrosTemplates) ...[
                                    const SizedBox(width: 4),
                                    IconButton(
                                      tooltip: 'Enviar cobro por WhatsApp',
                                      onPressed: () => showSaleWhatsAppDialog(
                                        context: context,
                                        ref: ref,
                                        detail: item,
                                        targetModule: TemplateModule.cobros,
                                        focusInstallment: nextInst,
                                        preferredTemplateKey:
                                            MessageTemplateKey.paymentReminder,
                                      ),
                                      icon: Icon(
                                        Icons.chat_outlined,
                                        color: scheme.primary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );

        if (!isExpanded) return listPane;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 420, child: listPane),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: scheme.outlineVariant.withValues(alpha: 0.4),
            ),
            Expanded(
              child: _selectedSaleId != null
                  ? SaleDetailView(
                      key: ValueKey('col_$_selectedSaleId'),
                      saleId: _selectedSaleId!,
                      embedded: true,
                      contextMode: SaleDetailContext.collections,
                    )
                  : const Center(
                      child: Text(
                        'Selecciona un cobro pendiente para ver su detalle',
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryPill extends StatelessWidget {
  const _SummaryPill({
    required this.label,
    required this.bg,
    required this.fg,
  });

  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}
