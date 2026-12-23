import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../widgets/company_logo_avatar.dart';
import 'about_screen.dart';
import 'backup_screen.dart';
import 'bank_accounts_screen.dart';
import 'categories_screen.dart';
import 'company_profile_screen.dart';
import 'customers_screen.dart';
import 'security_settings_screen.dart';
import 'telegram_settings_screen.dart';
import 'theme_settings_screen.dart';
import 'trash_screen.dart';
import 'whatsapp_templates_screen.dart';

enum _AdminSection {
  companyProfile(
    title: 'Perfil de la Empresa',
    subtitle: 'Logo, nombre, país, WhatsApp y recibo',
    icon: Icons.storefront_outlined,
  ),
  themes(
    title: 'Apariencia y Temas Pastel',
    subtitle: '4 temas claros y 4 temas oscuros',
    icon: Icons.palette_outlined,
  ),
  security(
    title: 'Seguridad y Privacidad',
    subtitle: 'PIN, biometría, recuperación y ocultar montos',
    icon: Icons.lock_outline_rounded,
  ),
  categories(
    title: 'Categorías',
    subtitle: 'Blusas, Faldas, Lencería, Belleza y más',
    icon: Icons.category_outlined,
  ),
  bankAccounts(
    title: 'Cuentas Bancarias',
    subtitle: 'Datos para transferencias y cobros',
    icon: Icons.account_balance_outlined,
  ),
  customers(
    title: 'Directorio de Clientes',
    subtitle: 'Nombres, WhatsApp, correos y direcciones',
    icon: Icons.people_outline_rounded,
  ),
  whatsapp(
    title: 'Plantillas y WhatsApp',
    subtitle: 'Mensajes asistidos y maquetado Cloud API',
    icon: Icons.chat_outlined,
  ),
  telegram(
    title: 'Telegram (Bot y Canal)',
    subtitle: 'Backups .zip, catálogo en canal y alertas',
    icon: Icons.send_rounded,
  ),
  trash(
    title: 'Papelera',
    subtitle: 'Restaurar elementos eliminados lógicamente',
    icon: Icons.delete_sweep_outlined,
  ),
  backup(
    title: 'Backup Manual y Automático',
    subtitle: 'Exportar/importar .zip y copias programadas',
    icon: Icons.backup_outlined,
  ),
  about(
    title: 'Acerca de',
    subtitle: 'Versión ${AppConstants.appVersion} · Información de la app',
    icon: Icons.info_outline_rounded,
  );

  const _AdminSection({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

/// Hub central del módulo Administración.
/// - En Tablet Horizontal (`>= 900dp`): Vista Maestro-Detalle (menú a la izquierda + detalle a la derecha).
/// - En Móvil y Tablet Vertical (`< 900dp`): Menú de tarjetas con navegación a cada pantalla.
class AdminHubScreen extends ConsumerStatefulWidget {
  const AdminHubScreen({super.key, this.asStandalonePage = false});

  final bool asStandalonePage;

  @override
  ConsumerState<AdminHubScreen> createState() => _AdminHubScreenState();
}

class _AdminHubScreenState extends ConsumerState<AdminHubScreen> {
  _AdminSection _selected = _AdminSection.themes;

  Widget _buildDetail(_AdminSection section, {required bool embedded}) {
    return switch (section) {
      _AdminSection.companyProfile => CompanyProfileView(embedded: embedded),
      _AdminSection.themes => ThemeSettingsView(embedded: embedded),
      _AdminSection.security => SecuritySettingsView(embedded: embedded),
      _AdminSection.categories => CategoriesView(embedded: embedded),
      _AdminSection.bankAccounts => BankAccountsView(embedded: embedded),
      _AdminSection.customers => CustomersView(embedded: embedded),
      _AdminSection.whatsapp => WhatsAppTemplatesView(embedded: embedded),
      _AdminSection.telegram => TelegramSettingsView(embedded: embedded),
      _AdminSection.trash => TrashView(embedded: embedded),
      _AdminSection.backup => BackupView(embedded: embedded),
      _AdminSection.about => AboutView(embedded: embedded),
    };
  }

  void _openSection(_AdminSection section, bool isExpanded) {
    if (section == _AdminSection.trash) {
      ref.invalidate(trashSnapshotProvider);
    }
    if (isExpanded) {
      setState(() => _selected = section);
    } else {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => _buildDetail(section, embedded: false),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final themeState = ref.watch(activeThemeStateProvider);
    final isExpanded = Responsive.isExpanded(context);
    final scheme = Theme.of(context).colorScheme;

    final menuList = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CompanyLogoAvatar(
                  logoPath: config?.logoPath,
                  size: 52,
                  borderRadius: 14,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (config?.companyName.isNotEmpty ?? false)
                            ? config!.companyName
                            : 'Tu negocio',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${config?.countryName ?? 'Ecuador'} (${config?.phoneCountryCode ?? '+593'}) · '
                        '${Theme.of(context).brightness == Brightness.dark ? themeState.palette.darkName : themeState.palette.lightName}',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (final section in _AdminSection.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              color: (isExpanded && _selected == section)
                  ? scheme.primaryContainer.withValues(alpha: 0.45)
                  : null,
              child: ListTile(
                leading: Icon(
                  section.icon,
                  color: (isExpanded && _selected == section)
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                ),
                title: Text(
                  section.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  section.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _openSection(section, isExpanded),
              ),
            ),
          ),
      ],
    );

    final Widget body = !isExpanded
        ? menuList
        : Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(width: 340, child: menuList),
              VerticalDivider(
                width: 1,
                thickness: 1,
                color: scheme.outlineVariant.withValues(alpha: 0.4),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: _buildDetail(_selected, embedded: true),
                ),
              ),
            ],
          );

    if (!widget.asStandalonePage) return body;
    return Scaffold(
      appBar: AppBar(title: const Text('Administración')),
      body: SafeArea(child: body),
    );
  }
}
