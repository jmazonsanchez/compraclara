import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../admin/admin_hub_screen.dart';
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
    label: 'Compras',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2_rounded,
  ),
  AppSectionItem(
    label: 'Ventas',
    icon: Icons.point_of_sale_outlined,
    selectedIcon: Icons.point_of_sale_rounded,
  ),
  AppSectionItem(
    label: 'Dashboard',
    icon: Icons.pie_chart_outline_rounded,
    selectedIcon: Icons.pie_chart_rounded,
  ),
  AppSectionItem(
    label: 'Admin',
    icon: Icons.tune_outlined,
    selectedIcon: Icons.tune_rounded,
  ),
];

/// Shell de navegación adaptativo de CompraClara:
/// - `< 600dp` (Móvil vertical): NavigationBar inferior.
/// - `600dp–899dp` (Móvil horizontal / Tablet vertical): NavigationRail compacto.
/// - `>= 900dp` (Tablet horizontal): NavigationRail extendido con etiquetas.
class AdaptiveShell extends ConsumerWidget {
  const AdaptiveShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navIndexProvider);
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final windowSize = Responsive.sizeOf(context);
    final useRail = windowSize != AppWindowSize.compact;
    final extendedRail = windowSize == AppWindowSize.expanded;

    final Widget body = switch (currentIndex) {
      0 => const HomeScreen(),
      1 => const PurchasesScreen(),
      2 => const SalesScreen(),
      3 => const DashboardScreen(),
      _ => const AdminHubScreen(),
    };

    final brandTitle = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;

    return Scaffold(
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
                            for (final item in kAppSections)
                              NavigationRailDestination(
                                icon: Icon(item.icon),
                                selectedIcon: Icon(item.selectedIcon),
                                label: Text(item.label),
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
                for (final item in kAppSections)
                  NavigationDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: item.label,
                  ),
              ],
            ),
    );
  }
}
