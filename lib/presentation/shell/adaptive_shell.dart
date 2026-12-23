import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../admin/admin_hub_screen.dart';
import '../collections/collections_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../home/home_screen.dart';
import '../purchases/purchases_screen.dart';
import '../sales/sales_screen.dart';
import '../widgets/company_logo_avatar.dart';

class AppSectionItem {
  const AppSectionItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const List<AppSectionItem> kAppSections = [
  AppSectionItem(
    label: 'Inicio',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
  ),
  AppSectionItem(
    label: 'Stock',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2_rounded,
  ),
  AppSectionItem(
    label: 'Ventas',
    icon: Icons.point_of_sale_outlined,
    selectedIcon: Icons.point_of_sale_rounded,
  ),
  AppSectionItem(
    label: 'Cobros',
    icon: Icons.request_quote_outlined,
    selectedIcon: Icons.request_quote_rounded,
  ),
  AppSectionItem(
    label: 'Dashboard',
    icon: Icons.pie_chart_outline_rounded,
    selectedIcon: Icons.pie_chart_rounded,
  ),
];

/// Shell de navegación adaptativo de CompraClara:
/// - `< 600dp` (Móvil vertical): NavigationBar inferior.
/// - `600dp–899dp` (Móvil horizontal / Tablet vertical): NavigationRail compacto.
/// - `>= 900dp` (Tablet horizontal): NavigationRail extendido con etiquetas.
class AdaptiveShell extends ConsumerStatefulWidget {
  const AdaptiveShell({super.key});

  @override
  ConsumerState<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends ConsumerState<AdaptiveShell> {
  bool _exitDialogOpen = false;

  Future<void> _handleBackPressed() async {
    if (!mounted) return;
    // Si estamos en otro módulo (Stock, Ventas, Dashboard o Admin),
    // retroceder siempre lleva primero a la sección Inicio (índice 0).
    final currentIndex = ref.read(navIndexProvider);
    if (currentIndex != 0) {
      ref.read(navIndexProvider.notifier).setIndex(0);
      return;
    }

    // Solo estando en Inicio se solicita confirmación para salir de la app.
    if (_exitDialogOpen) return;
    _exitDialogOpen = true;
    try {
      final shouldExit = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.exit_to_app_rounded),
          title: const Text('¿Salir de ${AppConstants.appName}?'),
          content: const Text(
            'Si confirmas, se cerrará la aplicación. Tus datos locales quedan guardados de forma segura.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Quedarse'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Salir'),
            ),
          ],
        ),
      );
      if (shouldExit == true) {
        await SystemNavigator.pop();
      }
    } finally {
      _exitDialogOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex =
        ref.watch(navIndexProvider).clamp(0, kAppSections.length - 1);
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final allSales = ref.watch(allSalesDetailsProvider).asData?.value ?? const [];
    final urgentCollectionsCount =
        allSales.where((s) => s.isDueOrOverdue).length;
    final windowSize = Responsive.sizeOf(context);
    final useRail = windowSize != AppWindowSize.compact;
    final extendedRail = windowSize == AppWindowSize.expanded;

    final Widget body = switch (currentIndex) {
      0 => const HomeScreen(),
      1 => const PurchasesScreen(),
      2 => const SalesScreen(),
      3 => const CollectionsScreen(),
      _ => const DashboardScreen(),
    };

    Widget buildNavIcon(int index, IconData iconData) {
      if (index == 3 && urgentCollectionsCount > 0) {
        return Badge.count(
          count: urgentCollectionsCount,
          child: Icon(iconData),
        );
      }
      return Icon(iconData);
    }

    final brandTitle = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBackPressed();
      },
      child: Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CompanyLogoAvatar(
              logoPath: config?.logoPath,
              size: 34,
              borderRadius: 10,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                '$brandTitle · ${kAppSections[currentIndex].label}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        actions: [
          Tooltip(
            message: hideAmounts ? 'Mostrar montos' : 'Ocultar montos',
            child: IconButton(
              onPressed: () =>
                  ref.read(privacyHideAmountsProvider.notifier).toggle(),
              icon: Icon(
                hideAmounts
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
              ),
            ),
          ),
          Tooltip(
            message: 'Administración',
            child: IconButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AdminHubScreen(asStandalonePage: true),
                ),
              ),
              icon: const Icon(Icons.tune_rounded),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: useRail
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.sizeOf(context).height -
                            kToolbarHeight -
                            MediaQuery.paddingOf(context).vertical,
                      ),
                      child: IntrinsicHeight(
                        child: NavigationRail(
                          selectedIndex: currentIndex,
                          extended: extendedRail,
                          labelType: extendedRail
                              ? NavigationRailLabelType.none
                              : NavigationRailLabelType.all,
                          onDestinationSelected: (idx) =>
                              ref.read(navIndexProvider.notifier).setIndex(idx),
                          destinations: [
                            for (var i = 0; i < kAppSections.length; i++)
                              NavigationRailDestination(
                                icon: buildNavIcon(i, kAppSections[i].icon),
                                selectedIcon: buildNavIcon(
                                  i,
                                  kAppSections[i].selectedIcon,
                                ),
                                label: Text(kAppSections[i].label),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Theme.of(context)
                        .colorScheme
                        .outlineVariant
                        .withValues(alpha: 0.4),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: body,
                    ),
                  ),
                ],
              )
            : Align(
                alignment: Alignment.topCenter,
                child: body,
              ),
      ),
      bottomNavigationBar: useRail
          ? null
          : NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: (idx) =>
                  ref.read(navIndexProvider.notifier).setIndex(idx),
              destinations: [
                for (var i = 0; i < kAppSections.length; i++)
                  NavigationDestination(
                    icon: buildNavIcon(i, kAppSections[i].icon),
                    selectedIcon: buildNavIcon(
                      i,
                      kAppSections[i].selectedIcon,
                    ),
                    label: kAppSections[i].label,
                  ),
              ],
            ),
      ),
    );
  }
}
