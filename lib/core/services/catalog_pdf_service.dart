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
import 'whatsapp_service.dart';

class _CatalogPdfPalette {
  const _CatalogPdfPalette({
    required this.accent,
    required this.accentDark,
    required this.softContainer,
    required this.ultraSoft,
    required this.border,
    required this.lineSoft,
    required this.haloPrimary,
    required this.haloSecondary,
  });

  final PdfColor accent;
  final PdfColor accentDark;
  final PdfColor softContainer;
  final PdfColor ultraSoft;
  final PdfColor border;
  final PdfColor lineSoft;
  final PdfColor haloPrimary;
  final PdfColor haloSecondary;

  static _CatalogPdfPalette fromPaletteId(String? paletteId) {
    return switch (paletteId) {
      'pastel_lavender' => const _CatalogPdfPalette(
          accent: PdfColor.fromInt(0xFF6650A4),
          accentDark: PdfColor.fromInt(0xFF2B1B59),
          softContainer: PdfColor.fromInt(0xFFEEE8FC),
          ultraSoft: PdfColor.fromInt(0xFFF9F6FF),
          border: PdfColor.fromInt(0xFFD9CEF2),
          lineSoft: PdfColor.fromInt(0xFFE5DDF7),
          haloPrimary: PdfColor.fromInt(0xFFF3EEFD),
          haloSecondary: PdfColor.fromInt(0xFFF8F4FE),
        ),
      'pastel_mint' => const _CatalogPdfPalette(
          accent: PdfColor.fromInt(0xFF357A6B),
          accentDark: PdfColor.fromInt(0xFF153D34),
          softContainer: PdfColor.fromInt(0xFFE0F4EE),
          ultraSoft: PdfColor.fromInt(0xFFF4FBF8),
          border: PdfColor.fromInt(0xFFC2E5DA),
          lineSoft: PdfColor.fromInt(0xFFD7EFE8),
          haloPrimary: PdfColor.fromInt(0xFFEBF8F4),
          haloSecondary: PdfColor.fromInt(0xFFF4FBF9),
        ),
      'pastel_peach' => const _CatalogPdfPalette(
          accent: PdfColor.fromInt(0xFFC26A46),
          accentDark: PdfColor.fromInt(0xFF4D2312),
          softContainer: PdfColor.fromInt(0xFFFCE8DE),
          ultraSoft: PdfColor.fromInt(0xFFFFF8F4),
          border: PdfColor.fromInt(0xFFF0CFC0),
          lineSoft: PdfColor.fromInt(0xFFF6DFD4),
          haloPrimary: PdfColor.fromInt(0xFFFDF0E9),
          haloSecondary: PdfColor.fromInt(0xFFFFF7F3),
        ),
      _ => const _CatalogPdfPalette(
          // pastel_rose (Rosa Polvo) por defecto
          accent: PdfColor.fromInt(0xFFB85472),
          accentDark: PdfColor.fromInt(0xFF4F1326),
          softContainer: PdfColor.fromInt(0xFFFBE6ED),
          ultraSoft: PdfColor.fromInt(0xFFFFF7FA),
          border: PdfColor.fromInt(0xFFEECAD6),
          lineSoft: PdfColor.fromInt(0xFFF4DBE4),
          haloPrimary: PdfColor.fromInt(0xFFFDF0F5),
          haloSecondary: PdfColor.fromInt(0xFFFFF7FA),
        ),
    };
  }
}

/// Generador de Catálogo visual PDF en formato **Celular 9:16 (tipo Historia)**
/// optimizado para ver en WhatsApp sin zoom: portada, 1 producto protagonista
/// por pantalla con todas sus fotos, diseño gráfico de fondo sutil tomado del
/// tema pastel activo, enlaces clicables de WhatsApp y contraportada de cierre.
/// Jamás expone costos de compra, únicamente precios de venta.
abstract final class CatalogPdfService {
  static const PdfPageFormat _mobileStoryFormat = PdfPageFormat(
    360,
    640,
    marginAll: 18,
  );

  static Future<Uint8List> buildCatalogPdf({
    required BusinessConfigRow? config,
    required List<ProductWithStock> items,
    required MediaStorageService media,
    String? title,
    String? subtitle,
    bool includeCoverAndClosing = true,
    bool groupByCategory = false,
    bool showSizeColor = true,
    bool showStockBadge = true,
  }) async {
    final pdfTheme = await PdfFontLoader.loadSpanishTheme();
    final palette = _CatalogPdfPalette.fromPaletteId(config?.themePaletteId);
    final companyName = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final catalogTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : 'Catálogo de Productos Disponibles';
    final catalogSubtitle = (subtitle != null && subtitle.trim().isNotEmpty)
        ? subtitle.trim()
        : 'Descubre nuestras piezas disponibles · Pedidos directos por WhatsApp';

    final doc = pw.Document(
      title: '$catalogTitle · $companyName',
      author: companyName,
      theme: pdfTheme,
    );

    // Cargar logo del negocio (si existe)
    pw.MemoryImage? logoImg;
    if (config?.logoPath != null && config!.logoPath!.isNotEmpty) {
      final bytes = await media.readBytes(config.logoPath!);
      if (bytes != null && bytes.isNotEmpty) {
        logoImg = pw.MemoryImage(bytes);
      }
    }

    // Cargar TODAS las fotos de cada producto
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

    // Ordenar opcionalmente por categoría
    final orderedItems = List<ProductWithStock>.from(items);
    if (groupByCategory) {
      orderedItems.sort((a, b) {
        final c = a.categoryName.toLowerCase().compareTo(
              b.categoryName.toLowerCase(),
            );
        if (c != 0) return c;
        return a.product.name.toLowerCase().compareTo(
              b.product.name.toLowerCase(),
            );
      });
    }

    final hasPhone = config != null && config.phoneNumber.trim().isNotEmpty;
    final phoneDisplay = hasPhone
        ? '${config.phoneCountryCode} ${config.phoneNumber}'
        : '';
    final normalizedWa = hasPhone
        ? AssistedWhatsAppService.normalizePhoneForWaMe(
            config.phoneCountryCode,
            config.phoneNumber,
          )
        : '';
    final social = (config?.socialLinks ?? '').trim();
    final address = (config?.address ?? '').trim();
    final thankYou = (config?.thankYouMessage.trim().isNotEmpty ?? false)
        ? config!.thankYouMessage.trim()
        : '¡Gracias por preferirnos! Escríbenos para separar tus favoritos.';

    String? productWaUrl(ProductWithStock item) {
      if (normalizedWa.isEmpty) return null;
      final price = CurrencyFormatter.formatCents(item.product.salePriceCents);
      final msg =
          'Hola $companyName, me interesa *${item.product.name}* ($price) del catálogo.';
      return 'https://wa.me/$normalizedWa?text=${Uri.encodeComponent(msg)}';
    }

    String? generalWaUrl() {
      if (normalizedWa.isEmpty) return null;
      final msg = 'Hola $companyName, vi tu catálogo y quisiera hacer un pedido.';
      return 'https://wa.me/$normalizedWa?text=${Uri.encodeComponent(msg)}';
    }

    // 1. PORTADA 9:16
    if (includeCoverAndClosing) {
      doc.addPage(
        pw.Page(
          pageTheme: _buildPageTheme(
            palette: palette,
            isCoverOrClosing: true,
          ),
          build: (ctx) => _buildCoverPage(
            companyName: companyName,
            catalogTitle: catalogTitle,
            catalogSubtitle: catalogSubtitle,
            logoImg: logoImg,
            itemCount: orderedItems.length,
            categoryNames: orderedItems
                .map((e) => e.categoryName)
                .toSet()
                .toList()
              ..sort(),
            phoneDisplay: phoneDisplay,
            social: social,
            waUrl: generalWaUrl(),
            palette: palette,
          ),
        ),
      );
    }

    // 2. PÁGINAS DE PRODUCTOS 9:16 (1 producto protagonista por pantalla)
    _addMobileStoryPages(
      doc: doc,
      items: orderedItems,
      productImages: productImages,
      companyName: companyName,
      logoImg: logoImg,
      phoneDisplay: phoneDisplay,
      palette: palette,
      showSizeColor: showSizeColor,
      showStockBadge: showStockBadge,
      productWaUrl: productWaUrl,
    );

    // 3. CONTRAPORTADA DE CIERRE 9:16
    if (includeCoverAndClosing) {
      doc.addPage(
        pw.Page(
          pageTheme: _buildPageTheme(
            palette: palette,
            isCoverOrClosing: true,
          ),
          build: (ctx) => _buildClosingPage(
            companyName: companyName,
            logoImg: logoImg,
            thankYou: thankYou,
            phoneDisplay: phoneDisplay,
            social: social,
            address: address,
            waUrl: generalWaUrl(),
            palette: palette,
          ),
        ),
      );
    }

    return doc.save();
  }

  /// Fondo vectorial boutique sutil sobre papel blanco (halos orgánicos en
  /// esquinas, anillos geométricos finos y marco delicado que realza las fotos).
  static pw.PageTheme _buildPageTheme({
    required _CatalogPdfPalette palette,
    required bool isCoverOrClosing,
  }) {
    const format = _mobileStoryFormat;
    return pw.PageTheme(
      pageFormat: format,
      margin: const pw.EdgeInsets.all(18),
      buildBackground: (ctx) => pw.FullPage(
        ignoreMargins: true,
        child: pw.CustomPaint(
          size: PdfPoint(format.width, format.height),
          painter: (canvas, size) {
            final w = size.x;
            final h = size.y;

            // Base blanca limpia
            canvas
              ..setFillColor(PdfColors.white)
              ..drawRect(0, 0, w, h)
              ..fillPath();

            if (isCoverOrClosing) {
              canvas
                ..setFillColor(palette.haloPrimary)
                ..drawEllipse(w * 0.92, h * 0.92, w * 0.42, w * 0.42)
                ..fillPath();

              canvas
                ..setFillColor(palette.haloSecondary)
                ..drawEllipse(w * 0.06, h * 0.08, w * 0.46, w * 0.46)
                ..fillPath();

              canvas
                ..setStrokeColor(palette.border)
                ..setLineWidth(0.9)
                ..drawEllipse(w * 0.88, h * 0.90, w * 0.34, w * 0.34)
                ..strokePath();

              canvas
                ..setStrokeColor(palette.lineSoft)
                ..setLineWidth(0.8)
                ..drawEllipse(w * 0.10, h * 0.10, w * 0.36, w * 0.36)
                ..strokePath();

              const inset = 12.0;
              canvas
                ..setStrokeColor(palette.border)
                ..setLineWidth(0.85)
                ..drawRRect(
                  inset,
                  inset,
                  w - inset * 2,
                  h - inset * 2,
                  10,
                  10,
                )
                ..strokePath();

              const inset2 = inset + 4.5;
              canvas
                ..setStrokeColor(palette.lineSoft)
                ..setLineWidth(0.45)
                ..drawRRect(
                  inset2,
                  inset2,
                  w - inset2 * 2,
                  h - inset2 * 2,
                  8,
                  8,
                )
                ..strokePath();
            } else {
              canvas
                ..setFillColor(palette.haloSecondary)
                ..drawEllipse(w * 0.98, h * 0.98, w * 0.24, w * 0.24)
                ..fillPath();

              canvas
                ..setFillColor(palette.haloSecondary)
                ..drawEllipse(w * 0.02, h * 0.02, w * 0.26, w * 0.26)
                ..fillPath();

              canvas
                ..setStrokeColor(palette.lineSoft)
                ..setLineWidth(0.65)
                ..drawEllipse(w * 0.96, h * 0.96, w * 0.19, w * 0.19)
                ..strokePath();

              canvas
                ..setStrokeColor(palette.lineSoft)
                ..setLineWidth(0.65)
                ..drawEllipse(w * 0.04, h * 0.04, w * 0.20, w * 0.20)
                ..strokePath();

              const inset = 8.0;
              canvas
                ..setStrokeColor(palette.lineSoft)
                ..setLineWidth(0.55)
                ..drawRRect(
                  inset,
                  inset,
                  w - inset * 2,
                  h - inset * 2,
                  8,
                  8,
                )
                ..strokePath();
            }

            void drawDiamond(double cx, double cy, double r, PdfColor col) {
              canvas
                ..setFillColor(col)
                ..moveTo(cx, cy + r)
                ..lineTo(cx + r, cy)
                ..lineTo(cx, cy - r)
                ..lineTo(cx - r, cy)
                ..closePath()
                ..fillPath();
            }

            final cornerOffset = isCoverOrClosing ? 26.0 : 16.0;
            final r = isCoverOrClosing ? 4.0 : 2.8;
            drawDiamond(cornerOffset, h - cornerOffset, r, palette.border);
            drawDiamond(w - cornerOffset, cornerOffset, r, palette.border);
            if (isCoverOrClosing) {
              drawDiamond(
                w - cornerOffset,
                h - cornerOffset,
                r * 0.75,
                palette.accent,
              );
              drawDiamond(
                cornerOffset,
                cornerOffset,
                r * 0.75,
                palette.accent,
              );
            }
          },
        ),
      ),
    );
  }

  static pw.Widget _buildCoverPage({
    required String companyName,
    required String catalogTitle,
    required String catalogSubtitle,
    required pw.MemoryImage? logoImg,
    required int itemCount,
    required List<String> categoryNames,
    required String phoneDisplay,
    required String social,
    required String? waUrl,
    required _CatalogPdfPalette palette,
  }) {
    return pw.Center(
      child: pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
              decoration: pw.BoxDecoration(
                color: palette.softContainer,
                borderRadius: pw.BorderRadius.circular(8),
                border: pw.Border.all(color: palette.border, width: 0.7),
              ),
              child: pw.Text(
                'CATÁLOGO OFICIAL  ·  ${DateFormatter.formatDate(DateTime.now())}',
                style: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                  color: palette.accent,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            pw.SizedBox(height: 22),
            if (logoImg != null) ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(6),
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(20),
                  border: pw.Border.all(color: palette.border, width: 1.2),
                ),
                child: pw.ClipRRect(
                  horizontalRadius: 15,
                  verticalRadius: 15,
                  child: pw.Image(
                    logoImg,
                    width: 84,
                    height: 84,
                    fit: pw.BoxFit.cover,
                  ),
                ),
              ),
              pw.SizedBox(height: 18),
            ],
            pw.Text(
              companyName.toUpperCase(),
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
                color: palette.accentDark,
                letterSpacing: 1.3,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Container(width: 64, height: 2, color: palette.accent),
            pw.SizedBox(height: 14),
            pw.Text(
              catalogTitle,
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontSize: 15,
                fontWeight: pw.FontWeight.bold,
                color: palette.accent,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              catalogSubtitle,
              textAlign: pw.TextAlign.center,
              style: const pw.TextStyle(
                fontSize: 9.5,
                color: PdfColors.grey700,
              ),
            ),
            pw.SizedBox(height: 18),
            if (categoryNames.isNotEmpty)
              pw.Wrap(
                spacing: 6,
                runSpacing: 6,
                alignment: pw.WrapAlignment.center,
                children: [
                  for (final cat in categoryNames.take(8))
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: pw.BoxDecoration(
                        color: palette.ultraSoft,
                        borderRadius: pw.BorderRadius.circular(6),
                        border: pw.Border.all(color: palette.border, width: 0.6),
                      ),
                      child: pw.Text(
                        cat,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: palette.accentDark,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            pw.SizedBox(height: 18),
            pw.Text(
              '$itemCount ${itemCount == 1 ? 'producto disponible' : 'productos disponibles'}',
              style: pw.TextStyle(
                fontSize: 9.5,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.grey800,
              ),
            ),
            if (waUrl != null) ...[
              pw.SizedBox(height: 18),
              _buildWhatsAppPill(
                label: 'Pedir por WhatsApp · $phoneDisplay',
                url: waUrl,
                palette: palette,
                large: true,
              ),
            ],
            if (social.isNotEmpty) ...[
              pw.SizedBox(height: 12),
              pw.Text(
                social,
                textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(
                  fontSize: 8.5,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static pw.Widget _buildClosingPage({
    required String companyName,
    required pw.MemoryImage? logoImg,
    required String thankYou,
    required String phoneDisplay,
    required String social,
    required String address,
    required String? waUrl,
    required _CatalogPdfPalette palette,
  }) {
    return pw.Center(
      child: pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            if (logoImg != null) ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(5),
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(18),
                  border: pw.Border.all(color: palette.border, width: 1),
                ),
                child: pw.ClipRRect(
                  horizontalRadius: 14,
                  verticalRadius: 14,
                  child: pw.Image(
                    logoImg,
                    width: 68,
                    height: 68,
                    fit: pw.BoxFit.cover,
                  ),
                ),
              ),
              pw.SizedBox(height: 16),
            ],
            pw.Text(
              '¿Te gustó alguna pieza?',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
                color: palette.accentDark,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              thankYou,
              textAlign: pw.TextAlign.center,
              style: const pw.TextStyle(
                fontSize: 10,
                color: PdfColors.grey700,
              ),
            ),
            pw.SizedBox(height: 18),
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.all(14),
              decoration: pw.BoxDecoration(
                color: palette.ultraSoft,
                borderRadius: pw.BorderRadius.circular(12),
                border: pw.Border.all(color: palette.border, width: 0.8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Text(
                    'Cómo realizar tu pedido',
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                      color: palette.accent,
                    ),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    '1. Toma captura o toca "Pedir por WhatsApp" en tu producto favorito.\n'
                    '2. Confirmamos disponibilidad y talla al instante.\n'
                    '3. Aceptamos Efectivo y Transferencia bancaria · Envíos a domicilio.',
                    textAlign: pw.TextAlign.center,
                    style: const pw.TextStyle(
                      fontSize: 9,
                      color: PdfColors.grey800,
                      lineSpacing: 3,
                    ),
                  ),
                ],
              ),
            ),
            if (waUrl != null) ...[
              pw.SizedBox(height: 18),
              _buildWhatsAppPill(
                label: 'Escríbenos por WhatsApp ($phoneDisplay)',
                url: waUrl,
                palette: palette,
                large: true,
              ),
            ],
            if (social.isNotEmpty || address.isNotEmpty) ...[
              pw.SizedBox(height: 14),
              pw.Text(
                [social, address].where((s) => s.isNotEmpty).join('  ·  '),
                textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(
                  fontSize: 8.5,
                  color: PdfColors.grey700,
                ),
              ),
            ],
            pw.SizedBox(height: 18),
            pw.Text(
              companyName,
              style: pw.TextStyle(
                fontSize: 9.5,
                fontWeight: pw.FontWeight.bold,
                color: palette.accent,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Páginas 9:16 (1 producto protagonista por pantalla tipo Historia de
  /// Instagram/WhatsApp — cero zoom en teléfono).
  static void _addMobileStoryPages({
    required pw.Document doc,
    required List<ProductWithStock> items,
    required Map<int, List<pw.MemoryImage>> productImages,
    required String companyName,
    required pw.MemoryImage? logoImg,
    required String phoneDisplay,
    required _CatalogPdfPalette palette,
    required bool showSizeColor,
    required bool showStockBadge,
    required String? Function(ProductWithStock) productWaUrl,
  }) {
    for (var idx = 0; idx < items.length; idx++) {
      final item = items[idx];
      final imgs = productImages[item.product.id] ?? const <pw.MemoryImage>[];
      final waUrl = productWaUrl(item);
      final isLowStock = item.availableQty > 0 && item.availableQty <= 2;

      final mainImg = imgs.isNotEmpty ? imgs.first : null;
      final secondaryImgs =
          imgs.length > 1 ? imgs.sublist(1) : const <pw.MemoryImage>[];
      final firstRowExtras = secondaryImgs.take(3).toList();
      final overflowExtras = secondaryImgs.length > 3
          ? secondaryImgs.sublist(3)
          : const <pw.MemoryImage>[];

      doc.addPage(
        pw.Page(
          pageTheme: _buildPageTheme(
            palette: palette,
            isCoverOrClosing: false,
          ),
          build: (ctx) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              // Barra superior compacta de marca + categoría
              pw.Row(
                children: [
                  if (logoImg != null) ...[
                    pw.ClipRRect(
                      horizontalRadius: 6,
                      verticalRadius: 6,
                      child: pw.Image(
                        logoImg,
                        width: 24,
                        height: 24,
                        fit: pw.BoxFit.cover,
                      ),
                    ),
                    pw.SizedBox(width: 8),
                  ],
                  pw.Expanded(
                    child: pw.Text(
                      companyName,
                      style: pw.TextStyle(
                        fontSize: 10.5,
                        fontWeight: pw.FontWeight.bold,
                        color: palette.accentDark,
                      ),
                    ),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: pw.BoxDecoration(
                      color: palette.softContainer,
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Text(
                      item.categoryName.toUpperCase(),
                      style: pw.TextStyle(
                        fontSize: 7.5,
                        fontWeight: pw.FontWeight.bold,
                        color: palette.accent,
                      ),
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 10),
              // Foto principal enorme ocupando el alto disponible
              pw.Expanded(
                child: pw.Stack(
                  children: [
                    if (mainImg != null)
                      pw.Container(
                        width: double.infinity,
                        height: double.infinity,
                        padding: const pw.EdgeInsets.all(6),
                        decoration: pw.BoxDecoration(
                          color: palette.ultraSoft,
                          borderRadius: pw.BorderRadius.circular(10),
                          border: pw.Border.all(
                            color: palette.border,
                            width: 0.7,
                          ),
                        ),
                        alignment: pw.Alignment.center,
                        child: pw.ClipRRect(
                          horizontalRadius: 7,
                          verticalRadius: 7,
                          child: pw.Image(mainImg, fit: pw.BoxFit.contain),
                        ),
                      )
                    else
                      pw.Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: pw.BoxDecoration(
                          color: palette.ultraSoft,
                          borderRadius: pw.BorderRadius.circular(12),
                          border: pw.Border.all(color: palette.border),
                        ),
                        alignment: pw.Alignment.center,
                        child: _buildInitialPlaceholder(
                          item.categoryName,
                          palette,
                          size: 84,
                        ),
                      ),
                    if (showStockBadge && isLowStock)
                      pw.Positioned(
                        top: 8,
                        left: 8,
                        child: _buildUrgencyBadge(
                          _lowStockLabel(item.availableQty),
                          palette,
                        ),
                      ),
                  ],
                ),
              ),
              // Tira de fotos secundarias (cuando tiene 2..4+ fotos)
              if (firstRowExtras.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < firstRowExtras.length; i++) ...[
                      if (i > 0) pw.SizedBox(width: 8),
                      _buildPhotoFrame(
                        firstRowExtras[i],
                        width: firstRowExtras.length == 1
                            ? 160
                            : (firstRowExtras.length == 2 ? 150 : 100),
                        height: 88,
                        palette: palette,
                        padding: 3,
                      ),
                    ],
                  ],
                ),
              ],
              pw.SizedBox(height: 12),
              // Tarjeta inferior de datos + precio + CTA WhatsApp
              pw.Container(
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(12),
                  border: pw.Border.all(color: palette.border, width: 0.9),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                  children: [
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                item.product.name,
                                maxLines: 2,
                                style: pw.TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: pw.FontWeight.bold,
                                  color: palette.accentDark,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Wrap(
                                spacing: 5,
                                runSpacing: 4,
                                children: [
                                  _buildMetaChip(item.product.gender, palette),
                                  if (showSizeColor &&
                                      (item.product.size?.isNotEmpty ?? false))
                                    _buildMetaChip(
                                      'Talla ${item.product.size}',
                                      palette,
                                    ),
                                  if (showSizeColor &&
                                      (item.product.color?.isNotEmpty ?? false))
                                    _buildMetaChip(
                                      item.product.color!,
                                      palette,
                                    ),
                                  if (item.product.brand?.isNotEmpty ?? false)
                                    _buildMetaChip(
                                      item.product.brand!,
                                      palette,
                                    ),
                                  if (showStockBadge)
                                    _buildMetaChip(
                                      'Disp: ${item.availableQty}',
                                      palette,
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(width: 8),
                        pw.Container(
                          padding: const pw.EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: pw.BoxDecoration(
                            color: palette.softContainer,
                            borderRadius: pw.BorderRadius.circular(10),
                            border: pw.Border.all(
                              color: palette.accent,
                              width: 0.8,
                            ),
                          ),
                          child: pw.Text(
                            CurrencyFormatter.formatCents(
                              item.product.salePriceCents,
                            ),
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                              color: palette.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (waUrl != null) ...[
                      pw.SizedBox(height: 10),
                      pw.Center(
                        child: _buildWhatsAppPill(
                          label: 'Pedir este producto por WhatsApp',
                          url: waUrl,
                          palette: palette,
                          large: true,
                        ),
                      ),
                    ] else if (phoneDisplay.isNotEmpty) ...[
                      pw.SizedBox(height: 6),
                      pw.Text(
                        'WhatsApp: $phoneDisplay',
                        textAlign: pw.TextAlign.center,
                        style: const pw.TextStyle(
                          fontSize: 8.5,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                '${idx + 1} / ${items.length}',
                textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey600,
                ),
              ),
            ],
          ),
        ),
      );

      // Si el producto tiene 5+ fotos, agregar páginas extra de galería 9:16
      for (var start = 0; start < overflowExtras.length; start += 4) {
        final end = (start + 4 < overflowExtras.length)
            ? start + 4
            : overflowExtras.length;
        final chunk = overflowExtras.sublist(start, end);
        doc.addPage(
          pw.Page(
            pageTheme: _buildPageTheme(
              palette: palette,
              isCoverOrClosing: false,
            ),
            build: (ctx) => pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Expanded(
                      child: pw.Text(
                        '${item.product.name} · Más fotos',
                        style: pw.TextStyle(
                          fontSize: 11.5,
                          fontWeight: pw.FontWeight.bold,
                          color: palette.accentDark,
                        ),
                      ),
                    ),
                    pw.Text(
                      CurrencyFormatter.formatCents(
                        item.product.salePriceCents,
                      ),
                      style: pw.TextStyle(
                        fontSize: 12.5,
                        fontWeight: pw.FontWeight.bold,
                        color: palette.accent,
                      ),
                    ),
                  ],
                ),
                pw.SizedBox(height: 12),
                pw.Expanded(
                  child: pw.Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: pw.WrapAlignment.center,
                    children: [
                      for (final extra in chunk)
                        _buildPhotoFrame(
                          extra,
                          width: chunk.length == 1 ? 316 : 154,
                          height: chunk.length <= 2 ? 240 : 210,
                          palette: palette,
                        ),
                    ],
                  ),
                ),
                if (waUrl != null) ...[
                  pw.SizedBox(height: 10),
                  pw.Center(
                    child: _buildWhatsAppPill(
                      label: 'Pedir por WhatsApp',
                      url: waUrl,
                      palette: palette,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }
    }
  }

  // ==================== COMPONENTES COMPARTIDOS PDF ====================

  static String _lowStockLabel(int qty) =>
      qty == 1 ? 'Última unidad' : 'Últimas $qty u.';

  static pw.Widget _buildMetaChip(String text, _CatalogPdfPalette palette) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: pw.BoxDecoration(
        color: palette.ultraSoft,
        borderRadius: pw.BorderRadius.circular(5),
        border: pw.Border.all(color: palette.lineSoft, width: 0.6),
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(fontSize: 8.2, color: palette.accentDark),
      ),
    );
  }

  static pw.Widget _buildUrgencyBadge(String text, _CatalogPdfPalette palette) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: pw.BoxDecoration(
        color: palette.accent,
        borderRadius: pw.BorderRadius.circular(5),
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.white,
        ),
      ),
    );
  }

  static pw.Widget _buildWhatsAppPill({
    required String label,
    required String url,
    required _CatalogPdfPalette palette,
    bool large = false,
  }) {
    return pw.UrlLink(
      destination: url,
      child: pw.Container(
        padding: pw.EdgeInsets.symmetric(
          horizontal: large ? 12 : 9,
          vertical: large ? 7 : 4,
        ),
        decoration: pw.BoxDecoration(
          color: palette.accent,
          borderRadius: pw.BorderRadius.circular(large ? 9 : 6),
        ),
        child: pw.Text(
          label,
          style: pw.TextStyle(
            fontSize: large ? 9 : 8.2,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
      ),
    );
  }

  static pw.Widget _buildPhotoFrame(
    pw.MemoryImage image, {
    required double width,
    required double height,
    required _CatalogPdfPalette palette,
    double padding = 4,
  }) {
    return pw.Container(
      width: width,
      height: height,
      padding: pw.EdgeInsets.all(padding),
      decoration: pw.BoxDecoration(
        color: palette.ultraSoft,
        borderRadius: pw.BorderRadius.circular(9),
        border: pw.Border.all(color: palette.border, width: 0.65),
      ),
      alignment: pw.Alignment.center,
      child: pw.ClipRRect(
        horizontalRadius: 6,
        verticalRadius: 6,
        child: pw.Image(
          image,
          width: width - padding * 2,
          height: height - padding * 2,
          fit: pw.BoxFit.contain,
        ),
      ),
    );
  }

  static pw.Widget _buildInitialPlaceholder(
    String categoryName,
    _CatalogPdfPalette palette, {
    required double size,
  }) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(
        color: palette.softContainer,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      alignment: pw.Alignment.center,
      child: pw.Text(
        (categoryName.isNotEmpty ? categoryName[0] : 'P').toUpperCase(),
        style: pw.TextStyle(
          fontSize: size * 0.36,
          fontWeight: pw.FontWeight.bold,
          color: palette.accent,
        ),
      ),
    );
  }

  /// Comparte un producto individual disponible (todas sus fotos + descripción
  /// + precio de venta, jamás el costo) listo para enviar al WhatsApp del cliente.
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
