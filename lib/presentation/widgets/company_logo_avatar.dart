import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/app_providers.dart';

/// Avatar reutilizable que muestra el logo local del negocio (cargado desde
/// `MediaStorageService`) o el ícono elegante por defecto de CompraClara.
class CompanyLogoAvatar extends ConsumerWidget {
  const CompanyLogoAvatar({
    super.key,
    this.logoPath,
    this.size = 40,
    this.borderRadius = 12,
  });

  final String? logoPath;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final path = logoPath;

    if (path == null || path.isEmpty) {
      return _fallback(scheme);
    }

    final media = ref.watch(mediaStorageProvider);
    return FutureBuilder<Uint8List?>(
      future: media.readBytes(path),
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null || bytes.isEmpty) {
          return _fallback(scheme);
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Image.memory(
            bytes,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallback(scheme),
          ),
        );
      },
    );
  }

  Widget _fallback(ColorScheme scheme) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        'assets/images/app_logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Icon(
            Icons.shopping_bag_rounded,
            size: size * 0.54,
            color: scheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
