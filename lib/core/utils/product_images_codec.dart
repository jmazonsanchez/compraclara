import 'dart:convert';

/// Codifica y decodifica múltiples rutas relativas de imágenes en `products.image_path`
/// manteniendo 100% compatibilidad con registros de 1 sola imagen.
abstract final class ProductImagesCodec {
  /// Devuelve la lista ordenada de rutas de imagen (la primera es la portada/principal).
  static List<String> parse(String? raw) {
    if (raw == null) return const [];
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return const [];
    if (trimmed.startsWith('[')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is List) {
          return decoded
              .whereType<String>()
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList();
        }
      } catch (_) {
        // Fallback si el texto no es JSON válido.
      }
    }
    return [trimmed];
  }

  /// Codifica la lista de rutas para persistir en SQLite (`null` si vacía,
  /// ruta simple si hay 1, JSON array si hay 2 o más).
  static String? encode(List<String> paths) {
    final cleaned = paths
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
    if (cleaned.isEmpty) return null;
    if (cleaned.length == 1) return cleaned.first;
    return jsonEncode(cleaned);
  }

  /// Devuelve la foto principal (portada) o `null` si el producto no tiene fotos.
  static String? primary(String? raw) {
    final list = parse(raw);
    return list.isEmpty ? null : list.first;
  }
}
