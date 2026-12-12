import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import 'sale_detail_screen.dart';
import 'sale_form_screen.dart';

/// Pantalla principal del Módulo Ventas (Maestro-Detalle en Tablet Horizontal `>= 900dp`).
class SalesScreen extends ConsumerStatefulWidget {
  const SalesScreen({super.key});

  @override
  ConsumerState<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends ConsumerState<SalesScreen> {
  String _filter = 'TODAS';
  String _search = '';
  int? _selectedSaleId;

  @override
  Widget build(BuildContext context) {
    final salesAsync = ref.watch(allSalesDetailsProvider);
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final isExpanded = Responsive.isExpanded(context);
    final scheme = Theme.of(context).colorScheme;

    return salesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error cargando ventas: $e')),
      data: (allSales) {
        final filtered = allSales.where((s) {
          if (_filter == 'POR_ENTREGAR') {
            if (s.sale.deliveryStatus != DeliveryStatus.porEntregar ||
                s.sale.status == SaleStatus.cancelada) {
              return false;
            }
          } else if (_filter != 'TODAS' && s.sale.status != _filter) {
            return false;
          }
          if (_search.isNotEmpty) {
            final q = _search.toLowerCase();
            if (!s.sale.saleCode.toLowerCase().contains(q) &&
                !s.customer.name.toLowerCase().contains(q)) {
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
                            hintText: 'Buscar por cliente o código...',
                            prefixIcon: Icon(Icons.search_rounded),
                          ),
                          onChanged: (v) => setState(() => _search = v.trim()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: () async {
                          final newId = await Navigator.of(context).push<int>(
                            MaterialPageRoute(
                              builder: (_) => const SaleFormScreen(),
                            ),
                          );
                          if (newId != null && mounted) {
                            setState(() => _selectedSaleId = newId);
                          }
                        },
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Venta'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final f in const [
                          ('TODAS', 'Todas'),
                          (SaleStatus.pendiente, 'Pendientes'),
                          (SaleStatus.enAbonos, 'En Abonos'),
                          (SaleStatus.efectiva, 'Efectivas'),
                          ('POR_ENTREGAR', 'Por entregar'),
                          (SaleStatus.cancelada, 'Canceladas'),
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
                              Icons.point_of_sale_outlined,
                              size: 52,
                              color: scheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'No hay ventas en este filtro',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            FilledButton.tonalIcon(
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const SaleFormScreen(),
                                ),
                              ),
                              icon: const Icon(Icons.add_rounded),
                              label: const Text('Registrar nueva venta'),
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
                        return Card(
                          color: selected
                              ? scheme.primaryContainer.withValues(alpha: 0.35)
                              : null,
                          child: ListTile(
                            onTap: () {
                              if (isExpanded) {
                                setState(() => _selectedSaleId = s.id);
                              } else {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SaleDetailView(saleId: s.id),
                                  ),
                                );
                              }
                            },
                            title: Text(
                              '${s.saleCode} · ${item.customer.name}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              '${DateFormatter.formatIsoDate(s.saleDate)} · ${SaleStatus.label(s.status)}'
                              '${s.deliveryStatus == DeliveryStatus.porEntregar && s.status != SaleStatus.cancelada ? ' · Por entregar' : ''}',
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  CurrencyFormatter.formatCents(
                                    s.grandTotalCents,
                                    hideAmount: hideAmounts,
                                  ),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (s.balanceDueCents > 0 &&
                                    s.status != SaleStatus.cancelada)
                                  Text(
                                    'Saldo: ${CurrencyFormatter.formatCents(s.balanceDueCents, hideAmount: hideAmounts)}',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: scheme.primary,
                                    ),
                                  ),
                              ],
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
            SizedBox(width: 390, child: listPane),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: scheme.outlineVariant.withValues(alpha: 0.4),
            ),
            Expanded(
              child: _selectedSaleId != null
                  ? SaleDetailView(
                      key: ValueKey(_selectedSaleId),
                      saleId: _selectedSaleId!,
                      embedded: true,
                    )
                  : const Center(
                      child: Text('Selecciona una venta para ver su detalle'),
                    ),
            ),
          ],
        );
      },
    );
  }
}
