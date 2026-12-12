import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../data/database/app_database.dart';
import '../../domain/models/inventory_models.dart';
import '../constants/app_constants.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';
import '../utils/product_images_codec.dart';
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

    final productImages = <int, List<pw.MemoryImage>>{};
    for (final item in items) {
      final paths = ProductImagesCodec.parse(item.product.imagePath);
      final loaded = <pw.MemoryImage>[];
      for (final path in paths) {
        if (path.isEmpty) continue;
        final bytes = await media.readBytes(path);
        if (bytes != null && bytes.isNotEmpty) {
          loaded.add(pw.MemoryImage(bytes));
        }
      }
      if (loaded.isNotEmpty) {
        productImages[item.product.id] = loaded;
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
    final frameBg = PdfColor.fromInt(0xFFFAF6F8);
    final borderCol = PdfColor.fromInt(0xFFE7D3DA);

    pw.Widget buildProductHeader(
      ProductWithStock item,
      int photoCount, {
      bool isContinuation = false,
    }) {
      final metaParts = <String>[
        item.categoryName,
        item.product.gender,
        if (showSizeColor && (item.product.size?.isNotEmpty ?? false))
          'Talla: ${item.product.size}',
        if (showSizeColor && (item.product.color?.isNotEmpty ?? false))
          'Color: ${item.product.color}',
        if (item.product.brand?.isNotEmpty ?? false)
          'Marca: ${item.product.brand}',
      ];

      return pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  isContinuation
                      ? '${item.product.name} (más fotos)'
                      : item.product.name,
                  style: pw.TextStyle(
                    fontSize: isContinuation ? 11.5 : 14,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey900,
                  ),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  metaParts.join('  ·  '),
                  style: const pw.TextStyle(
                    fontSize: 9.5,
                    color: PdfColors.grey700,
                  ),
                ),
                if (!isContinuation && photoCount > 1) ...[
                  pw.SizedBox(height: 3),
                  pw.Text(
                    '$photoCount fotografías del producto',
                    style: pw.TextStyle(
                      fontSize: 8.5,
                      color: accent,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          ),
          pw.SizedBox(width: 10),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: pw.BoxDecoration(
                  color: softBg,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(color: accent, width: 0.7),
                ),
                child: pw.Text(
                  CurrencyFormatter.formatCents(item.product.salePriceCents),
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: accent,
                  ),
                ),
              ),
              if (showStockBadge) ...[
                pw.SizedBox(height: 4),
                pw.Text(
                  'Disponible: ${item.availableQty}',
                  style: const pw.TextStyle(
                    fontSize: 8.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ],
          ),
        ],
      );
    }

    pw.Widget buildPhotoFrame(
      pw.MemoryImage image, {
      required double width,
      required double height,
    }) {
      return pw.Container(
        width: width,
        height: height,
        padding: const pw.EdgeInsets.all(4),
        decoration: pw.BoxDecoration(
          color: frameBg,
          borderRadius: pw.BorderRadius.circular(8),
          border: pw.Border.all(color: borderCol, width: 0.6),
        ),
        alignment: pw.Alignment.center,
        child: pw.ClipRRect(
          horizontalRadius: 6,
          verticalRadius: 6,
          child: pw.Image(
            image,
            width: width - 8,
            height: height - 8,
            fit: pw.BoxFit.contain,
          ),
        ),
      );
    }

    List<pw.Widget> buildProductBlocks(ProductWithStock item) {
      final imgs = productImages[item.product.id] ?? const <pw.MemoryImage>[];

      if (imgs.isEmpty) {
        return [
          pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 14),
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              borderRadius: pw.BorderRadius.circular(10),
              border: pw.Border.all(color: borderCol),
            ),
            child: pw.Row(
              children: [
                pw.Container(
                  width: 72,
                  height: 72,
                  decoration: pw.BoxDecoration(
                    color: softBg,
                    borderRadius: pw.BorderRadius.circular(8),
                  ),
                  alignment: pw.Alignment.center,
                  child: pw.Text(
                    (item.categoryName.isNotEmpty
                            ? item.categoryName[0]
                            : 'P')
                        .toUpperCase(),
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: accent,
                    ),
                  ),
                ),
                pw.SizedBox(width: 12),
                pw.Expanded(child: buildProductHeader(item, 0)),
              ],
            ),
          ),
        ];
      }

      if (imgs.length == 1) {
        return [
          pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 16),
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              borderRadius: pw.BorderRadius.circular(10),
              border: pw.Border.all(color: borderCol),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                buildProductHeader(item, 1),
                pw.SizedBox(height: 10),
                pw.Center(
                  child: buildPhotoFrame(imgs.first, width: 380, height: 250),
                ),
              ],
            ),
          ),
        ];
      }

      // 2 o más fotos: agrupamos en bloques de hasta 4 fotos (2 filas de 2 fotos
      // grandes) para que cada bloque quepa cómodamente en una página A4 y nunca
      // se corte ni genere desbordamiento aunque un producto tenga hasta 10 fotos.
      final blocks = <pw.Widget>[];
      const photosPerBlock = 4;
      for (var start = 0; start < imgs.length; start += photosPerBlock) {
        final end = (start + photosPerBlock < imgs.length)
            ? start + photosPerBlock
            : imgs.length;
        final chunk = imgs.sublist(start, end);
        final isContinuation = start > 0;
        final isSingleInRow = chunk.length == 1;

        blocks.add(
          pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 16),
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              borderRadius: pw.BorderRadius.circular(10),
              border: pw.Border.all(color: borderCol),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                buildProductHeader(
                  item,
                  imgs.length,
                  isContinuation: isContinuation,
                ),
                pw.SizedBox(height: 10),
                if (isSingleInRow)
                  pw.Center(
                    child: buildPhotoFrame(chunk.first, width: 380, height: 240),
                  )
                else
                  pw.Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: pw.WrapAlignment.center,
                    children: [
                      for (final img in chunk)
                        buildPhotoFrame(
                          img,
                          width: 252,
                          height: chunk.length <= 2 ? 235 : 210,
                        ),
                    ],
                  ),
              ],
            ),
          ),
        );
      }
      return blocks;
    }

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
                  child: pw.Image(
                    logoImg,
                    width: 44,
                    height: 44,
                    fit: pw.BoxFit.cover,
                  ),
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
          for (final item in items) ...buildProductBlocks(item),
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
    final imagePaths = ProductImagesCodec.parse(item.product.imagePath);
    for (var i = 0; i < imagePaths.length; i++) {
      final bytes = await media.readBytes(imagePaths[i]);
      if (bytes != null && bytes.isNotEmpty) {
        final suffix = imagePaths.length > 1 ? '_${i + 1}' : '';
        files.add(
          XFile.fromData(
            bytes,
            mimeType: 'image/jpeg',
            name: '${item.product.name.replaceAll(' ', '_')}$suffix.jpg',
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
