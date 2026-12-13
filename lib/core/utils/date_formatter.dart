import 'package:intl/intl.dart';

/// Formateador oficial de fechas (`dd-mm-AAAA`) y nomenclatura de compras.
abstract final class DateFormatter {
  static final DateFormat _ddMmYyyy = DateFormat('dd-MM-yyyy');
  static final DateFormat _ddMmYyyyHm = DateFormat('dd-MM-yyyy HH:mm');
  static final DateFormat _backupStamp = DateFormat('dd-MM-yyyy-HH-mm-ss');

  static String formatDate(DateTime date) => _ddMmYyyy.format(date.toLocal());

  static String formatDateTime(DateTime date) =>
      _ddMmYyyyHm.format(date.toLocal());

  static String formatBackupTimestamp(DateTime date) =>
      _backupStamp.format(date.toLocal());

  /// Formatea una fecha ISO-8601 almacenada en SQLite a `dd-mm-AAAA`.
  static String formatIsoDate(String? iso) {
    if (iso == null || iso.isEmpty) return '-';
    final parsed = DateTime.tryParse(iso);
    if (parsed == null) return iso;
    return formatDate(parsed);
  }

  /// Genera el nombre estándar de un ingreso/compra de stock:
  /// `STOCK <N> - <CATEGORÍA> [dd-mm-AAAA]`
  static String buildPurchaseName({
    required int sequenceNumber,
    required String categoryName,
    required DateTime date,
  }) {
    final cleanCategory = categoryName.trim().toUpperCase();
    return 'STOCK $sequenceNumber - $cleanCategory [${formatDate(date)}]';
  }

  static String nowIsoUtc() => DateTime.now().toUtc().toIso8601String();
}
