import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../data/database/app_database.dart';
import '../../domain/models/inventory_models.dart';
import '../constants/app_constants.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';
import 'media_storage_service.dart';
import 'pdf_font_loader.dart';

/// Generador de Catálogo visual PDF de productos disponibles (solo precio de venta,
/// jamás costo de compra) + compartir producto individual por WhatsApp.
abstract final class CatalogPdfService {
  static Future<Uint8List> buildCatalogPdf({
    required BusinessConfigRow? config,
    required List<ProductWithStock> items,
    required MediaStorageService media,
    String? subtitle,
    bool showSizeColor = true,
    bool showStockBadge = true,
  }) async {
    final pdfTheme = await PdfFontLoader.loadSpanishTheme();
    final doc = pw.Document(
      title: 'Catálogo ${(config?.companyName.isNotEmpty ?? false) ? config!.companyName : AppConstants.appName}',
      theme: pdfTheme,
    );

    pw.MemoryImage? logoImg;
    if (config?.logoPath != null && config!.logoPath!.isNotEmpty) {
      final bytes = await media.readBytes(config.logoPath!);
      if (bytes != null && bytes.isNotEmpty) {
        logoImg = pw.MemoryImage(bytes);
      }
    }

    final productImages = <int, pw.MemoryImage>{};
    for (final item in items) {
      final path = item.product.imagePath;
      if (path != null && path.isNotEmpty) {
        final bytes = await media.readBytes(path);
        if (bytes != null && bytes.isNotEmpty) {
          productImages[item.product.id] = pw.MemoryImage(bytes);
        }
      }
    }

    final companyName = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final whatsapp = (config != null && config.phoneNumber.isNotEmpty)
        ? 'WhatsApp: ${config.phoneCountryCode} ${config.phoneNumber}'
        : '';
    final social = config?.socialLinks ?? '';
    final accent = PdfColor.fromInt(0xFFB85472);
    final softBg = PdfColor.fromInt(0xFFFDF1F4);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (ctx) => pw.Container(
          padding: const pw.EdgeInsets.all(14),
          margin: const pw.EdgeInsets.only(bottom: 14),
          decoration: pw.BoxDecoration(
            color: softBg,
            borderRadius: pw.BorderRadius.circular(10),
            border: pw.Border.all(color: accent, width: 0.7),
          ),
          child: pw.Row(
            children: [
              if (logoImg != null) ...[
                pw.ClipRRect(
                  horizontalRadius: 8,
                  verticalRadius: 8,
                  child: pw.Image(logoImg, width: 44, height: 44, fit: pw.BoxFit.cover),
                ),
                pw.SizedBox(width: 12),
              ],
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      companyName,
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                        color: accent,
                      ),
                    ),
                    pw.Text(
                      subtitle ?? 'Catálogo de Productos Disponibles',
                      style: const pw.TextStyle(fontSize: 10),
                    ),
                    if (whatsapp.isNotEmpty || social.isNotEmpty)
                      pw.Text(
                        [whatsapp, social]
                            .where((s) => s.isNotEmpty)
                            .join('  ·  '),
                        style: const pw.TextStyle(
                          fontSize: 9,
                          color: PdfColors.grey700,
                        ),
                      ),
                  ],
                ),
              ),
              pw.Text(
                DateFormatter.formatDate(DateTime.now()),
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
        footer: (ctx) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 10),
          child: pw.Text(
            '${config?.thankYouMessage ?? ''}  ·  Pág. ${ctx.pageNumber}/${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
        ),
        build: (ctx) => [
          pw.Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final item in items)
                pw.Container(
                  width: 264,
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(8),
                    border: pw.Border.all(color: PdfColors.grey300),
                  ),
                  child: pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Container(
                        width: 68,
                        height: 68,
                        decoration: pw.BoxDecoration(
                          color: softBg,
                          borderRadius: pw.BorderRadius.circular(6),
                        ),
                        alignment: pw.Alignment.center,
                        child: productImages[item.product.id] != null
                            ? pw.ClipRRect(
                                horizontalRadius: 6,
                                verticalRadius: 6,
                                child: pw.Image(
                                  productImages[item.product.id]!,
                                  width: 68,
                                  height: 68,
                                  fit: pw.BoxFit.cover,
                                ),
                              )
                            : pw.Text(
                                (item.categoryName.isNotEmpty
                                        ? item.categoryName[0]
                                        : 'P')
                                    .toUpperCase(),
                                style: pw.TextStyle(
                                  fontSize: 22,
                                  fontWeight: pw.FontWeight.bold,
                                  color: accent,
                                ),
                              ),
                      ),
                      pw.SizedBox(width: 10),
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              item.product.name,
                              maxLines: 2,
                              style: pw.TextStyle(
                                fontSize: 10.5,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.SizedBox(height: 2),
                            pw.Text(
                              '${item.categoryName} · ${item.product.gender}',
                              style: const pw.TextStyle(
                                fontSize: 8.5,
                                color: PdfColors.grey700,
                              ),
                            ),
                            if (showSizeColor &&
                                ((item.product.size?.isNotEmpty ?? false) ||
                                    (item.product.color?.isNotEmpty ?? false)))
                              pw.Text(
                                [
                                  if (item.product.size?.isNotEmpty ?? false)
                                    'Talla: ${item.product.size}',
                                  if (item.product.color?.isNotEmpty ?? false)
                                    'Color: ${item.product.color}',
                                ].join(' · '),
                                style: const pw.TextStyle(
                                  fontSize: 8.5,
                                  color: PdfColors.grey700,
                                ),
                              ),
                            pw.SizedBox(height: 6),
                            pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Text(
                                  CurrencyFormatter.formatCents(
                                    item.product.salePriceCents,
                                  ),
                                  style: pw.TextStyle(
                                    fontSize: 13,
                                    fontWeight: pw.FontWeight.bold,
                                    color: accent,
                                  ),
                                ),
                                if (showStockBadge)
                                  pw.Container(
                                    padding: const pw.EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: pw.BoxDecoration(
                                      color: softBg,
                                      borderRadius: pw.BorderRadius.circular(4),
                                    ),
                                    child: pw.Text(
                                      'Disp: ${item.availableQty}',
                                      style: pw.TextStyle(
                                        fontSize: 8,
                                        color: accent,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );

    return doc.save();
  }

  /// Comparte un producto individual disponible (foto + descripción + precio de venta,
  /// jamás el costo) listo para enviar al WhatsApp del cliente.
  static Future<void> shareSingleProduct({
    required ProductWithStock item,
    required BusinessConfigRow? config,
    required MediaStorageService media,
  }) async {
    final company = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final price = CurrencyFormatter.formatCents(item.product.salePriceCents);
    final details = <String>[
      '✨ *${item.product.name}*',
      'Precio: *$price*',
      if (item.product.size?.isNotEmpty ?? false)
        'Talla: ${item.product.size}',
      if (item.product.color?.isNotEmpty ?? false)
        'Color: ${item.product.color}',
      if (item.product.brand?.isNotEmpty ?? false)
        'Marca: ${item.product.brand}',
      'Disponible: ${item.availableQty} unidad(es)',
      '— $company',
    ].join('\n');

    final files = <XFile>[];
    if (item.product.imagePath != null && item.product.imagePath!.isNotEmpty) {
      final bytes = await media.readBytes(item.product.imagePath!);
      if (bytes != null && bytes.isNotEmpty) {
        files.add(
          XFile.fromData(
            bytes,
            mimeType: 'image/jpeg',
            name: '${item.product.name.replaceAll(' ', '_')}.jpg',
          ),
        );
      }
    }

    await SharePlus.instance.share(
      ShareParams(
        text: details,
        files: files.isEmpty ? null : files,
        subject: item.product.name,
      ),
    );
  }
}
