import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/sales_models.dart';
import '../admin/backup_screen.dart';
import '../catalog/catalog_builder_screen.dart';
import '../purchases/purchase_detail_screen.dart';
import '../purchases/purchase_form_dialog.dart';
import '../sales/sale_detail_screen.dart';
import '../sales/sale_form_screen.dart';
import '../widgets/company_logo_avatar.dart';

/// Pantalla de Inicio (Home) de CompraClara:
/// - Resumen del día, botones rápidos, Agenda de Cobros (Hoy/Vencidos),
///   Pedidos por entregar, Ventas pendientes, aviso de respaldo y compras habilitadas.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final summariesAsync = ref.watch(purchaseSummariesProvider);
    final salesAsync = ref.watch(allSalesDetailsProvider);
    final backupDue = ref.watch(backupDueProvider).asData?.value ?? false;
    final telegramSettings =
        ref.watch(telegramSettingsProvider).asData?.value;
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final columns = Responsive.gridColumns(
      context,
      compact: 1,
      medium: 2,
      expanded: 3,
    );
    final scheme = Theme.of(context).colorScheme;

    final summaries = summariesAsync.asData?.value ?? const [];
    final enabledPurchases = summaries
        .where((s) => s.purchase.status == PurchaseStatus.habilitada)
        .toList();

    final allSales = salesAsync.asData?.value ?? const [];
    final now = DateTime.now();
    bool isToday(String? iso) {
      if (iso == null) return false;
      final d = DateTime.tryParse(iso)?.toLocal();
      if (d == null) return false;
      return d.year == now.year && d.month == now.month && d.day == now.day;
    }

    var todayEffectiveCents = 0;
    var todayCollectedCents = 0;
    var totalPendingCents = 0;

    for (final detail in allSales) {
      final s = detail.sale;
      if (s.status == SaleStatus.efectiva && isToday(s.confirmedAt ?? s.saleDate)) {
        todayEffectiveCents += s.productsNetTotalCents;
      }
      if (s.status == SaleStatus.pendiente || s.status == SaleStatus.enAbonos) {
        totalPendingCents += s.balanceDueCents;
      }
      for (final p in detail.payments) {
        if (isToday(p.paymentDate)) {
          todayCollectedCents += p.amountCents;
        }
      }
    }

    final dueInstallments = allSales.where((s) => s.isDueOrOverdue).toList()
      ..sort(SaleWithDetails.compareByClosestCollectionDate);
    final toDeliver = allSales
        .where(
          (s) =>
              s.sale.deliveryStatus == DeliveryStatus.porEntregar &&
              s.sale.status != SaleStatus.cancelada,
        )
        .toList();
    final pendingConfirm =
        allSales.where((s) => s.sale.status == SaleStatus.pendiente).toList();

    final companyName = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;

    final kpiCards = [
      _HomeKpiCard(
        icon: Icons.trending_up_rounded,
        label: 'Ventas efectivas hoy',
        value: CurrencyFormatter.formatCents(
          todayEffectiveCents,
          hideAmount: hideAmounts,
        ),
        sublabel: 'Productos cobrados (sin envíos)',
      ),
      _HomeKpiCard(
        icon: Icons.account_balance_wallet_outlined,
        label: 'Cobros recibidos hoy',
        value: CurrencyFormatter.formatCents(
          todayCollectedCents,
          hideAmount: hideAmounts,
        ),
        sublabel: 'Pagos únicos y abonos del día',
      ),
      _HomeKpiCard(
        icon: Icons.hourglass_bottom_rounded,
        label: 'Total por cobrar',
        value: CurrencyFormatter.formatCents(
          totalPendingCents,
          hideAmount: hideAmounts,
        ),
        sublabel:
            '${pendingConfirm.length} pend. · ${dueInstallments.length} cobro(s) hoy · Ver Cobros',
        onTap: () => ref.read(navIndexProvider.notifier).setIndex(3),
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Cabecera saludo + acciones rápidas
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CompanyLogoAvatar(
                            logoPath: config?.logoPath,
                            size: 48,
                            borderRadius: 14,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hola, $companyName',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  'Hoy es ${DateFormatter.formatDate(now)} · ${enabledPurchases.length} ingreso(s) de stock habilitado(s)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const SaleFormScreen(),
                              ),
                            ),
                            icon: const Icon(Icons.add_shopping_cart_rounded),
                            label: const Text('Nueva Venta'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () => showPurchaseFormDialog(context, ref),
                            icon: const Icon(Icons.add_box_outlined),
                            label: const Text('Nuevo Stock'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const CatalogBuilderScreen(),
                              ),
                            ),
                            icon: const Icon(Icons.menu_book_outlined),
                            label: const Text('Catálogo PDF'),
                          ),
                          if (telegramSettings?.isBotReady ?? false)
                            OutlinedButton.icon(
                              onPressed: () async {
                                final res = await ref
                                    .read(telegramServiceProvider)
                                    .sendDailySummary(
                                      businessName: companyName,
                                      todayRevenueCents: todayEffectiveCents,
                                      todayCollectedCents: todayCollectedCents,
                                      totalReceivableCents: totalPendingCents,
                                      dueTodayCount: dueInstallments.length,
                                      pendingDeliveriesCount: toDeliver.length,
                                    );
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(res.message)),
                                  );
                                }
                              },
                              icon: const Icon(Icons.send_rounded, size: 18),
                              label: const Text('Resumen Telegram'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (backupDue) ...[
                const SizedBox(height: 12),
                Card(
                  color: scheme.secondaryContainer.withValues(alpha: 0.65),
                  child: ListTile(
                    leading: Icon(Icons.backup_outlined, color: scheme.primary),
                    title: const Text(
                      'Respaldo local recomendado',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Exporta una copia .zip para proteger tus datos y comprobantes.',
                    ),
                    trailing: FilledButton.tonal(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const BackupView(),
                        ),
                      ),
                      child: const Text('Respaldar'),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              // KPIs del día
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 12.0;
                  final itemW =
                      (constraints.maxWidth - (spacing * (columns - 1))) /
                          columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final card in kpiCards)
                        SizedBox(width: itemW, child: card),
                    ],
                  );
                },
              ),
              if (dueInstallments.isNotEmpty) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Agenda de Cobros (Hoy y Vencidos · ${dueInstallments.length})',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          ref.read(navIndexProvider.notifier).setIndex(3),
                      child: const Text('Ver todos'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                for (final item in dueInstallments.take(5))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      color: scheme.primaryContainer.withValues(alpha: 0.35),
                      child: ListTile(
                        leading: Icon(
                          Icons.notifications_active_outlined,
                          color: scheme.primary,
                        ),
                        title: Text(
                          '${item.customer.name} · ${item.sale.saleCode}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          'Cobro: ${DateFormatter.formatIsoDate(item.effectiveCollectionDateIso)} · Saldo: ${CurrencyFormatter.formatCents(item.sale.balanceDueCents, hideAmount: hideAmounts)}',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => SaleDetailView(
                              saleId: item.sale.id,
                              contextMode: SaleDetailContext.collections,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
              if (toDeliver.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Pedidos por Entregar (${toDeliver.length})',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                for (final item in toDeliver.take(5))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(Icons.local_shipping_outlined),
                        title: Text(
                          '${item.sale.saleCode} · ${item.customer.name}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Pago: ${SaleStatus.label(item.sale.status)} · Total: ${CurrencyFormatter.formatCents(item.sale.grandTotalCents, hideAmount: hideAmounts)}',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                SaleDetailView(saleId: item.sale.id),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 16),
              Text(
                'Ingresos de Stock Habilitados (${enabledPurchases.length})',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              if (enabledPurchases.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      'Aún no tienes ingresos de stock habilitados. Toca "Nuevo Stock" para comenzar.',
                      style: TextStyle(color: scheme.onSurfaceVariant),
                    ),
                  ),
                )
              else
                for (final s in enabledPurchases)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        title: Text(
                          s.purchase.name,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Vendidas: ${s.soldUnits}/${s.totalUnits} · Disponibles: ${s.availableUnits} · Inversión: ${CurrencyFormatter.formatCents(s.totalInvestmentCents, hideAmount: hideAmounts)}',
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: s.soldProgress,
                                minHeight: 6,
                              ),
                            ),
                          ],
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                PurchaseDetailView(purchaseId: s.purchase.id),
                          ),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeKpiCard extends StatelessWidget {
  const _HomeKpiCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.sublabel,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final String sublabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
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
                    Icon(icon, size: 19, color: scheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        label,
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
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                Text(
                  sublabel,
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
