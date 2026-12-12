import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/responsive.dart';
import '../../data/providers/app_providers.dart';
import '../theme/app_theme.dart';

/// Pantalla de Apariencia y los 8 Temas Pastel (4 Claros + 4 Oscuros) con
/// vista previa en tiempo real y persistencia en SQLite.
class ThemeSettingsView extends ConsumerWidget {
  const ThemeSettingsView({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(activeThemeStateProvider);
    final scheme = Theme.of(context).colorScheme;
    final columns = Responsive.gridColumns(
      context,
      compact: 1,
      medium: 2,
      expanded: 2,
    );

    Future<void> selectTheme(AppPastelPalette palette, ThemeMode mode) async {
      await ref.read(adminRepositoryProvider).updateTheme(
            themePaletteId: palette.id,
            themeMode: AppTheme.serializeThemeMode(mode),
          );
    }

    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Modo de apariencia',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<ThemeMode>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Claro', maxLines: 1),
                            icon: Icon(Icons.light_mode_outlined),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Oscuro', maxLines: 1),
                            icon: Icon(Icons.dark_mode_outlined),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('Auto', maxLines: 1),
                            icon: Icon(Icons.brightness_auto_outlined),
                          ),
                        ],
                        selected: {themeState.mode},
                        onSelectionChanged: (set) =>
                            selectTheme(themeState.palette, set.first),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                '4 Temas Pastel · Modo Claro',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              _PaletteGrid(
                columns: columns,
                isDark: false,
                activePalette: themeState.palette,
                activeMode: themeState.mode,
                onSelect: (p) => selectTheme(p, ThemeMode.light),
              ),
              const SizedBox(height: 20),
              Text(
                '4 Temas Pastel · Modo Oscuro',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              _PaletteGrid(
                columns: columns,
                isDark: true,
                activePalette: themeState.palette,
                activeMode: themeState.mode,
                onSelect: (p) => selectTheme(p, ThemeMode.dark),
              ),
              const SizedBox(height: 18),
              Card(
                color: scheme.primaryContainer.withValues(alpha: 0.45),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(Icons.palette_outlined, color: scheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Tema activo: ${Theme.of(context).brightness == Brightness.dark ? themeState.palette.darkName : themeState.palette.lightName} (${switch (themeState.mode) {
                            ThemeMode.light => 'Modo Claro',
                            ThemeMode.dark => 'Modo Oscuro',
                            ThemeMode.system => 'Automático',
                          }})',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Apariencia y Temas')),
      body: SafeArea(child: content),
    );
  }
}

class _PaletteGrid extends StatelessWidget {
  const _PaletteGrid({
    required this.columns,
    required this.isDark,
    required this.activePalette,
    required this.activeMode,
    required this.onSelect,
  });

  final int columns;
  final bool isDark;
  final AppPastelPalette activePalette;
  final ThemeMode activeMode;
  final ValueChanged<AppPastelPalette> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final effectiveDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 10.0;
        final itemWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final palette in AppPastelPalette.values)
              SizedBox(
                width: itemWidth,
                child: Builder(
                  builder: (context) {
                    final selected = activePalette == palette &&
                        (isDark
                            ? (activeMode == ThemeMode.dark ||
                                (activeMode == ThemeMode.system &&
                                    effectiveDark))
                            : (activeMode == ThemeMode.light ||
                                (activeMode == ThemeMode.system &&
                                    !effectiveDark)));
                    final colors =
                        isDark ? palette.darkPreview : palette.lightPreview;
                    return InkWell(
                      onTap: () => onSelect(palette),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 84),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: selected
                                ? scheme.primary
                                : scheme.outlineVariant.withValues(alpha: 0.5),
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: colors[2],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: colors[0].withValues(alpha: 0.5),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    top: 6,
                                    left: 6,
                                    child: CircleAvatar(
                                      radius: 9,
                                      backgroundColor: colors[0],
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 6,
                                    right: 6,
                                    child: CircleAvatar(
                                      radius: 8,
                                      backgroundColor: colors[1],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isDark
                                        ? palette.darkName
                                        : palette.lightName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    palette.tagline,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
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
                            if (selected)
                              Icon(
                                Icons.check_circle_rounded,
                                color: scheme.primary,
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
      },
    );
  }
}
