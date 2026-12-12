import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/inventory_models.dart';
import '../catalog/catalog_builder_screen.dart';
import 'purchase_detail_screen.dart';
import 'purchase_form_dialog.dart';

/// Pantalla principal del Módulo Compras (con Maestro-Detalle en Tablet Horizontal `>= 900dp`).
class PurchasesScreen extends ConsumerStatefulWidget {
  const PurchasesScreen({super.key});

  @override
  ConsumerState<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends ConsumerState<PurchasesScreen> {
  String _search = '';
  String _statusFilter = PurchaseStatus.habilitada;
  int? _selectedPurchaseId;

  @override
  Widget build(BuildContext context) {
    final summariesAsync = ref.watch(purchaseSummariesProvider);
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final isExpanded = Responsive.isExpanded(context);
    final scheme = Theme.of(context).colorScheme;

    return summariesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error cargando ingresos de stock: $e')),
      data: (allSummaries) {
        final filtered = allSummaries.where((s) {
          if (_statusFilter != 'TODAS' && s.purchase.status != _statusFilter) {
            return false;
          }
          if (_search.isNotEmpty) {
            final q = _search.toLowerCase();
            if (!s.purchase.name.toLowerCase().contains(q) &&
                !s.categoryName.toLowerCase().contains(q)) {
              return false;
            }
          }
          return true;
        }).toList();

        if (isExpanded &&
            filtered.isNotEmpty &&
            (_selectedPurchaseId == null ||
                !filtered.any((f) => f.purchase.id == _selectedPurchaseId))) {
          _selectedPurchaseId = filtered.first.purchase.id;
        }

        final listPane = Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: 'Buscar stock o categoría...',
                            prefixIcon: Icon(Icons.search_rounded),
                          ),
                          onChanged: (v) => setState(() => _search = v.trim()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: () async {
                          final id = await showPurchaseFormDialog(context, ref);
                          if (id != null && mounted) {
                            setState(() => _selectedPurchaseId = id);
                          }
                        },
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Nuevo Stock'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      Wrap(
                        spacing: 6,
                        children: [
                          for (final st in const [
                            (PurchaseStatus.habilitada, 'Habilitados'),
                            (PurchaseStatus.completada, 'Completados'),
                            ('TODAS', 'Todos'),
                          ])
                            ChoiceChip(
                              label: Text(st.$2),
                              selected: _statusFilter == st.$1,
                              onSelected: (_) =>
                                  setState(() => _statusFilter = st.$1),
                            ),
                        ],
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const CatalogBuilderScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.menu_book_outlined, size: 18),
                        label: const Text('Catálogo PDF'),
                      ),
                    ],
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
                              Icons.inventory_2_outlined,
                              size: 52,
                              color: scheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'No hay ingresos de stock en esta vista',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Registra tu primer ingreso de stock (ej. STOCK 1 - BLUSAS) para cargar productos y controlar tus existencias.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: scheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 12),
                            FilledButton.tonalIcon(
                              onPressed: () =>
                                  showPurchaseFormDialog(context, ref),
                              icon: const Icon(Icons.add_rounded),
                              label: const Text('Registrar primer stock'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, idx) {
                        final item = filtered[idx];
                        final selected = isExpanded &&
                            _selectedPurchaseId == item.purchase.id;
                        return _PurchaseCard(
                          summary: item,
                          hideAmounts: hideAmounts,
                          selected: selected,
                          onTap: () {
                            if (isExpanded) {
                              setState(
                                () => _selectedPurchaseId = item.purchase.id,
                              );
                            } else {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => PurchaseDetailView(
                                    purchaseId: item.purchase.id,
                                  ),
                                ),
                              );
                            }
                          },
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
            SizedBox(width: 380, child: listPane),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: scheme.outlineVariant.withValues(alpha: 0.4),
            ),
            Expanded(
              child: _selectedPurchaseId != null
                  ? PurchaseDetailView(
                      key: ValueKey(_selectedPurchaseId),
                      purchaseId: _selectedPurchaseId!,
                      embedded: true,
                    )
                  : const Center(
                      child: Text(
                        'Selecciona un ingreso de stock para ver su detalle',
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _PurchaseCard extends StatelessWidget {
  const _PurchaseCard({
    required this.summary,
    required this.hideAmounts,
    required this.selected,
    required this.onTap,
  });

  final PurchaseSummary summary;
  final bool hideAmounts;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pct = (summary.soldProgress * 100).round();

    return Card(
      color: selected ? scheme.primaryContainer.withValues(alpha: 0.35) : null,
      child: InkWell(
        onTap: onTap,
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
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  if (summary.purchase.allowsPartialPayments)
                    Tooltip(
                      message: 'Permite abonos parciales',
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.tertiaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Abonos',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: scheme.onTertiaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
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
                    'Inversión: ${CurrencyFormatter.formatCents(summary.totalInvestmentCents, hideAmount: hideAmounts)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Vendidas: ${summary.soldUnits}/${summary.totalUnits} ($pct%)',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                  if (summary.reservedUnits > 0)
                    Text(
                      'Res: ${summary.reservedUnits}',
                      style: TextStyle(color: scheme.primary),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: summary.soldProgress,
                  minHeight: 6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
