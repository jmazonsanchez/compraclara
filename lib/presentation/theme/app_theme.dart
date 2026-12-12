import 'package:material_ui/material_ui.dart';

/// Catálogo de las 4 paletas pastel de CompraClara, cada una con versión
/// Modo Claro y Modo Oscuro = 8 temas pastel en total.
enum AppPastelPalette {
  pastelRose(
    id: 'pastel_rose',
    lightName: 'Rosa Polvo',
    darkName: 'Rosa Nocturno',
    tagline: 'Suave y elegante para moda y belleza',
    lightPreview: [Color(0xFFB85472), Color(0xFFF6D5DF), Color(0xFFFFF8FA)],
    darkPreview: [Color(0xFFF0A3B8), Color(0xFF4A2532), Color(0xFF191316)],
  ),
  pastelLavender(
    id: 'pastel_lavender',
    lightName: 'Lavanda Suave',
    darkName: 'Lavanda Nocturna',
    tagline: 'Sofisticado, sereno y contemporáneo',
    lightPreview: [Color(0xFF6F59A8), Color(0xFFE4DCFA), Color(0xFFFAF8FF)],
    darkPreview: [Color(0xFFC7B5F8), Color(0xFF33294E), Color(0xFF15131C)],
  ),
  pastelMint(
    id: 'pastel_mint',
    lightName: 'Menta Salvia',
    darkName: 'Menta Nocturna',
    tagline: 'Fresco, claro y enfocado en finanzas',
    lightPreview: [Color(0xFF357A6B), Color(0xFFD2EFE7), Color(0xFFF5FCF9)],
    darkPreview: [Color(0xFF8CD6C4), Color(0xFF1D3F38), Color(0xFF111917)],
  ),
  pastelPeach(
    id: 'pastel_peach',
    lightName: 'Durazno Crema',
    darkName: 'Durazno Nocturno',
    tagline: 'Cálido, acogedor y estilo boutique',
    lightPreview: [Color(0xFFC26A46), Color(0xFFFBE0D3), Color(0xFFFFFAF7)],
    darkPreview: [Color(0xFFF5B698), Color(0xFF4A2B1F), Color(0xFF1B1412)],
  );

  const AppPastelPalette({
    required this.id,
    required this.lightName,
    required this.darkName,
    required this.tagline,
    required this.lightPreview,
    required this.darkPreview,
  });

  final String id;
  final String lightName;
  final String darkName;
  final String tagline;
  final List<Color> lightPreview;
  final List<Color> darkPreview;

  static AppPastelPalette fromId(String? id) {
    return AppPastelPalette.values.firstWhere(
      (p) => p.id == id,
      orElse: () => AppPastelPalette.pastelRose,
    );
  }
}

abstract final class AppTheme {
  static ThemeMode parseThemeMode(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  static String serializeThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }

  static ThemeData buildTheme(
    AppPastelPalette palette, {
    required Brightness brightness,
  }) {
    final scheme = switch ((palette, brightness)) {
      // 4 TEMAS PASTEL MODO CLARO
      (AppPastelPalette.pastelRose, Brightness.light) => ColorScheme.fromSeed(
          seedColor: const Color(0xFFD87B94),
          brightness: Brightness.light,
          surface: const Color(0xFFFFF8FA),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          surfaceContainerLow: const Color(0xFFFDF1F4),
          surfaceContainer: const Color(0xFFF9E7EC),
          surfaceContainerHigh: const Color(0xFFF3DCE3),
          primary: const Color(0xFFB85472),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFF8D8E2),
          onPrimaryContainer: const Color(0xFF4F1326),
          secondary: const Color(0xFF7D5F79),
          tertiary: const Color(0xFF3E7F70),
        ),
      (AppPastelPalette.pastelLavender, Brightness.light) =>
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF8C78C8),
          brightness: Brightness.light,
          surface: const Color(0xFFFAF8FF),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          surfaceContainerLow: const Color(0xFFF3EFFE),
          surfaceContainer: const Color(0xFFEBE4FA),
          surfaceContainerHigh: const Color(0xFFE1D7F6),
          primary: const Color(0xFF6650A4),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFE5DCFF),
          onPrimaryContainer: const Color(0xFF241252),
          secondary: const Color(0xFF6C6384),
          tertiary: const Color(0xFF91597C),
        ),
      (AppPastelPalette.pastelMint, Brightness.light) => ColorScheme.fromSeed(
          seedColor: const Color(0xFF5CA895),
          brightness: Brightness.light,
          surface: const Color(0xFFF5FCF9),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          surfaceContainerLow: const Color(0xFFECF8F3),
          surfaceContainer: const Color(0xFFE0F2EC),
          surfaceContainerHigh: const Color(0xFFD2EAE2),
          primary: const Color(0xFF2D7667),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFCDEEE5),
          onPrimaryContainer: const Color(0xFF0A332A),
          secondary: const Color(0xFF53726B),
          tertiary: const Color(0xFF6E6AA3),
        ),
      (AppPastelPalette.pastelPeach, Brightness.light) => ColorScheme.fromSeed(
          seedColor: const Color(0xFFE08C68),
          brightness: Brightness.light,
          surface: const Color(0xFFFFFAF7),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          surfaceContainerLow: const Color(0xFFFDF2EC),
          surfaceContainer: const Color(0xFFF9E6DC),
          surfaceContainerHigh: const Color(0xFFF2D9CC),
          primary: const Color(0xFFBA5E3A),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFFCDFD1),
          onPrimaryContainer: const Color(0xFF471B0A),
          secondary: const Color(0xFF846458),
          tertiary: const Color(0xFF4B7D6E),
        ),

      // 4 TEMAS PASTEL MODO OSCURO
      (AppPastelPalette.pastelRose, Brightness.dark) => ColorScheme.fromSeed(
          seedColor: const Color(0xFFE59AB0),
          brightness: Brightness.dark,
          surface: const Color(0xFF191316),
          surfaceContainerLowest: const Color(0xFF130E11),
          surfaceContainerLow: const Color(0xFF221A1E),
          surfaceContainer: const Color(0xFF2B2025),
          surfaceContainerHigh: const Color(0xFF35282E),
          primary: const Color(0xFFF0A3B8),
          onPrimary: const Color(0xFF421022),
          primaryContainer: const Color(0xFF5A2738),
          onPrimaryContainer: const Color(0xFFFFD9E3),
          secondary: const Color(0xFFD6B9D1),
          tertiary: const Color(0xFF8FD0BF),
        ),
      (AppPastelPalette.pastelLavender, Brightness.dark) =>
        ColorScheme.fromSeed(
          seedColor: const Color(0xFFC1B0F4),
          brightness: Brightness.dark,
          surface: const Color(0xFF15131C),
          surfaceContainerLowest: const Color(0xFF100E16),
          surfaceContainerLow: const Color(0xFF1E1B28),
          surfaceContainer: const Color(0xFF272334),
          surfaceContainerHigh: const Color(0xFF312C41),
          primary: const Color(0xFFCBB9FA),
          onPrimary: const Color(0xFF2C1A5E),
          primaryContainer: const Color(0xFF433176),
          onPrimaryContainer: const Color(0xFFEBE3FF),
          secondary: const Color(0xFFC7C0DC),
          tertiary: const Color(0xFFE7B1CF),
        ),
      (AppPastelPalette.pastelMint, Brightness.dark) => ColorScheme.fromSeed(
          seedColor: const Color(0xFF8CD6C4),
          brightness: Brightness.dark,
          surface: const Color(0xFF111917),
          surfaceContainerLowest: const Color(0xFF0C1311),
          surfaceContainerLow: const Color(0xFF192421),
          surfaceContainer: const Color(0xFF212F2B),
          surfaceContainerHigh: const Color(0xFF2A3B36),
          primary: const Color(0xFF8CD6C4),
          onPrimary: const Color(0xFF0A342B),
          primaryContainer: const Color(0xFF1F4E44),
          onPrimaryContainer: const Color(0xFFD2F5EB),
          secondary: const Color(0xFFB3CCC5),
          tertiary: const Color(0xFFC2BFEA),
        ),
      (AppPastelPalette.pastelPeach, Brightness.dark) => ColorScheme.fromSeed(
          seedColor: const Color(0xFFF4B497),
          brightness: Brightness.dark,
          surface: const Color(0xFF1B1412),
          surfaceContainerLowest: const Color(0xFF140F0D),
          surfaceContainerLow: const Color(0xFF251C19),
          surfaceContainer: const Color(0xFF302420),
          surfaceContainerHigh: const Color(0xFF3C2D28),
          primary: const Color(0xFFF5B698),
          onPrimary: const Color(0xFF481C0A),
          primaryContainer: const Color(0xFF63311E),
          onPrimaryContainer: const Color(0xFFFFE1D3),
          secondary: const Color(0xFFDCC0B4),
          tertiary: const Color(0xFF96CEBD),
        ),
    };

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: brightness == Brightness.light
            ? scheme.surfaceContainerLowest
            : scheme.surfaceContainerLow,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(
              alpha: brightness == Brightness.light ? 0.45 : 0.35,
            ),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.light
            ? scheme.surfaceContainerLow
            : scheme.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.65),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: brightness == Brightness.light
            ? scheme.surfaceContainerLowest
            : scheme.surfaceContainerLow,
        indicatorColor: scheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: brightness == Brightness.light
            ? scheme.surfaceContainerLowest
            : scheme.surfaceContainerLow,
        indicatorColor: scheme.primaryContainer,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
