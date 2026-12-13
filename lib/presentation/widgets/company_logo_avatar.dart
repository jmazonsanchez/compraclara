import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/app_providers.dart';

/// Avatar reutilizable que muestra el logo local del negocio (cargado desde
/// `MediaStorageService`) con caché en memoria para evitar parpadeos al cambiar
/// entre módulos, o el ícono elegante por defecto de Compra Clara si no hay logo.
class CompanyLogoAvatar extends ConsumerStatefulWidget {
  const CompanyLogoAvatar({
    super.key,
    this.logoPath,
    this.size = 40,
    this.borderRadius = 12,
  });

  final String? logoPath;
  final double size;
  final double borderRadius;

  static final Map<String, Uint8List> _bytesCache = {};

  /// Precarga en caché los bytes de un logo recién guardado para mostrarlo sin demora.
  static void primeCache(String path, Uint8List bytes) {
    if (path.isNotEmpty && bytes.isNotEmpty) {
      _bytesCache[path] = bytes;
    }
  }

  /// Limpia la caché en memoria al reemplazar, eliminar o restaurar un backup.
  static void invalidateCache([String? path]) {
    if (path == null) {
      _bytesCache.clear();
    } else {
      _bytesCache.remove(path);
    }
  }

  @override
  ConsumerState<CompanyLogoAvatar> createState() => _CompanyLogoAvatarState();
}

class _CompanyLogoAvatarState extends ConsumerState<CompanyLogoAvatar> {
  Uint8List? _bytes;
  bool _loading = false;
  bool _missing = false;

  @override
  void initState() {
    super.initState();
    _syncFromCacheOrLoad();
  }

  @override
  void didUpdateWidget(covariant CompanyLogoAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.logoPath != widget.logoPath ||
        (widget.logoPath != null &&
            !CompanyLogoAvatar._bytesCache.containsKey(widget.logoPath))) {
      _syncFromCacheOrLoad();
    }
  }

  void _syncFromCacheOrLoad() {
    final path = widget.logoPath;
    if (path == null || path.isEmpty) {
      _bytes = null;
      _loading = false;
      _missing = true;
      return;
    }

    final cached = CompanyLogoAvatar._bytesCache[path];
    if (cached != null && cached.isNotEmpty) {
      _bytes = cached;
      _loading = false;
      _missing = false;
      return;
    }

    _loading = true;
    _missing = false;
    _loadBytes(path);
  }

  Future<void> _loadBytes(String path) async {
    final media = ref.read(mediaStorageProvider);
    final loaded = await media.readBytes(path);
    if (!mounted || widget.logoPath != path) return;
    if (loaded != null && loaded.isNotEmpty) {
      CompanyLogoAvatar._bytesCache[path] = loaded;
      setState(() {
        _bytes = loaded;
        _loading = false;
        _missing = false;
      });
    } else {
      setState(() {
        _bytes = null;
        _loading = false;
        _missing = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final path = widget.logoPath;

    if (path == null || path.isEmpty) {
      return _fallback(scheme);
    }

    final bytes = CompanyLogoAvatar._bytesCache[path] ?? _bytes;
    if (bytes != null && bytes.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Image.memory(
          bytes,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (_, _, _) => _fallback(scheme),
        ),
      );
    }

    // Mientras se lee el logo por primera vez en la sesión, evita parpadear el
    // logo por defecto de Compra Clara mostrando un contenedor neutro suave.
    if (_loading && !_missing) {
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      );
    }

    return _fallback(scheme);
  }

  Widget _fallback(ColorScheme scheme) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: Image.asset(
        'assets/images/app_logo.png',
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          child: Icon(
            Icons.shopping_bag_rounded,
            size: widget.size * 0.54,
            color: scheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
