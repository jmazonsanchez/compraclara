import 'package:flutter/widgets.dart';

/// Clasificación responsiva para CompraClara (Móvil + Tablet, Vertical + Horizontal).
enum AppWindowSize {
  /// Móvil vertical (`< 600dp`): NavigationBar inferior, 1 columna.
  compact,

  /// Móvil horizontal y Tablet vertical (`600dp – 899dp`): NavigationRail compacto, 2 columnas.
  medium,

  /// Tablet horizontal (`>= 900dp`): NavigationRail extendido, Maestro-Detalle y 3-4 columnas.
  expanded,
}

abstract final class Responsive {
  static const double mediumBreakpoint = 600;
  static const double expandedBreakpoint = 900;

  static AppWindowSize sizeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return fromWidth(width);
  }

  static AppWindowSize fromWidth(double width) {
    if (width >= expandedBreakpoint) return AppWindowSize.expanded;
    if (width >= mediumBreakpoint) return AppWindowSize.medium;
    return AppWindowSize.compact;
  }

  static bool isCompact(BuildContext context) =>
      sizeOf(context) == AppWindowSize.compact;

  static bool isMedium(BuildContext context) =>
      sizeOf(context) == AppWindowSize.medium;

  static bool isExpanded(BuildContext context) =>
      sizeOf(context) == AppWindowSize.expanded;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.landscape;

  static int gridColumns(
    BuildContext context, {
    int compact = 1,
    int medium = 2,
    int expanded = 3,
  }) {
    return switch (sizeOf(context)) {
      AppWindowSize.compact => compact,
      AppWindowSize.medium => medium,
      AppWindowSize.expanded => expanded,
    };
  }
}
