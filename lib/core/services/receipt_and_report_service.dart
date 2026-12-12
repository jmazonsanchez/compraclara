import 'dart:convert';
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../data/database/app_database.dart';
import '../../domain/models/inventory_models.dart';
import '../../domain/models/sales_models.dart';
import '../constants/app_constants.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';
import 'media_storage_service.dart';
import 'pdf_font_loader.dart';

/// Generador de:
/// 1. Comprobante / Nota de Venta visual (PDF y PNG) con logo y desglose separado de envío.
/// 2. Reporte completo de Cierre de Compra (PDF y CSV/Excel).
abstract final class ReceiptAndReportService {
  static Future<Uint8List> buildSaleReceiptPdf({
    required SaleWithDetails detail,
    required BusinessConfigRow? config,
    required MediaStorageService media,
    BankAccountRow? primaryBank,
  }) async {
    final pdfTheme = await PdfFontLoader.loadSpanishTheme();
    final doc = pw.Document(
      title: 'Nota de Venta ${detail.sale.saleCode}',
      theme: pdfTheme,
    );
    pw.MemoryImage? logoImg;
    if (config?.logoPath != null && config!.logoPath!.isNotEmpty) {
      final bytes = await media.readBytes(config.logoPath!);
      if (bytes != null && bytes.isNotEmpty) {
        logoImg = pw.MemoryImage(bytes);
      }
    }

    final company = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final s = detail.sale;
    final accent = PdfColor.fromInt(0xFFB85472);
    final softBg = PdfColor.fromInt(0xFFFDF1F4);
    final statusBadgeText = switch (s.status) {
      SaleStatus.efectiva => 'PAGADO · EFECTIVA',
      SaleStatus.enAbonos => 'EN ABONOS (PARCIAL)',
      SaleStatus.cancelada => 'ANULADA',
      _ => 'PENDIENTE DE PAGO',
    };
    final statusColor = switch (s.status) {
      SaleStatus.efectiva => PdfColors.green700,
      SaleStatus.enAbonos => PdfColors.orange700,
      SaleStatus.cancelada => PdfColors.red700,
      _ => PdfColors.amber800,
    };

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a5,
        margin: const pw.EdgeInsets.all(20),
        footer: (ctx) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 8),
          child: pw.Center(
            child: pw.Text(
              config?.thankYouMessage ?? '¡Gracias por tu compra!',
              style: const pw.TextStyle(
                fontSize: 8.5,
                color: PdfColors.grey700,
              ),
            ),
          ),
        ),
        build: (ctx) => [
            // Cabecera negocio
            pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                color: softBg,
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Row(
                children: [
                  if (logoImg != null) ...[
                    pw.ClipRRect(
                      horizontalRadius: 6,
                      verticalRadius: 6,
                      child: pw.Image(
                        logoImg,
                        width: 40,
                        height: 40,
                        fit: pw.BoxFit.cover,
                      ),
                    ),
                    pw.SizedBox(width: 10),
                  ],
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          company,
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: accent,
                          ),
                        ),
                        if (config != null && config.phoneNumber.isNotEmpty)
                          pw.Text(
                            'WhatsApp: ${config.phoneCountryCode} ${config.phoneNumber}',
                            style: const pw.TextStyle(fontSize: 8.5),
                          ),
                        if (config?.socialLinks?.isNotEmpty ?? false)
                          pw.Text(
                            config!.socialLinks!,
                            style: const pw.TextStyle(
                              fontSize: 8.5,
                              color: PdfColors.grey700,
                            ),
                          ),
                      ],
                    ),
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'NOTA DE VENTA',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        s.saleCode,
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                          color: accent,
                        ),
                      ),
                      pw.Text(
                        DateFormatter.formatIsoDate(s.saleDate),
                        style: const pw.TextStyle(fontSize: 8.5),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 10),
            // Cliente + Estado
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Cliente: ${detail.customer.name}',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      if (detail.customer.phoneNumber?.isNotEmpty ?? false)
                        pw.Text(
                          'Tel: ${detail.customer.phoneCountryCode} ${detail.customer.phoneNumber}',
                          style: const pw.TextStyle(fontSize: 8.5),
                        ),
                      if (detail.customer.address?.isNotEmpty ?? false)
                        pw.Text(
                          'Dir: ${detail.customer.address}',
                          style: const pw.TextStyle(fontSize: 8.5),
                        ),
                    ],
                  ),
                ),
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(6),
                    border: pw.Border.all(color: statusColor, width: 1.2),
                  ),
                  child: pw.Text(
                    statusBadgeText,
                    style: pw.TextStyle(
                      fontSize: 8.5,
                      fontWeight: pw.FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 10),
            // Tabla de productos
            pw.TableHelper.fromTextArray(
              headerStyle: pw.TextStyle(
                fontSize: 8.5,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: pw.BoxDecoration(color: accent),
              cellStyle: const pw.TextStyle(fontSize: 8.5),
              cellAlignments: {
                0: pw.Alignment.center,
                1: pw.Alignment.centerLeft,
                2: pw.Alignment.centerRight,
                3: pw.Alignment.centerRight,
              },
              headers: const ['Cant.', 'Producto', 'P. Unit.', 'Subtotal'],
              data: [
                for (final line in detail.items)
                  [
                    '${line.item.quantity}',
                    line.productName,
                    CurrencyFormatter.formatCents(line.item.finalUnitPriceCents),
                    CurrencyFormatter.formatCents(line.item.netLineTotalCents),
                  ],
              ],
            ),
            pw.SizedBox(height: 10),
            // Desglose separado obligatorio (Productos vs Envío)
            pw.Container(
              padding: const pw.EdgeInsets.all(10),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                children: [
                  _pdfRow(
                    'Subtotal productos',
                    CurrencyFormatter.formatCents(s.productsSubtotalCents),
                  ),
                  if (s.discountTotalCents > 0)
                    _pdfRow(
                      'Descuentos',
                      '-${CurrencyFormatter.formatCents(s.discountTotalCents)}',
                    ),
                  _pdfRow(
                    'Subtotal neto productos',
                    CurrencyFormatter.formatCents(s.productsNetTotalCents),
                  ),
                  _pdfRow(
                    'Valor de envío a domicilio (adicional)',
                    CurrencyFormatter.formatCents(s.shippingFeeCents),
                  ),
                  pw.Divider(color: PdfColors.grey400),
                  _pdfRow(
                    'TOTAL A PAGAR',
                    CurrencyFormatter.formatCents(s.grandTotalCents),
                    bold: true,
                    fontSize: 11,
                  ),
                  if (s.isInstallment || s.paidAmountCents > 0) ...[
                    pw.SizedBox(height: 4),
                    _pdfRow(
                      'Abonado / Pagado',
                      CurrencyFormatter.formatCents(s.paidAmountCents),
                    ),
                    _pdfRow(
                      'Saldo pendiente',
                      CurrencyFormatter.formatCents(s.balanceDueCents),
                      bold: s.balanceDueCents > 0,
                    ),
                    if (s.balanceDueCents > 0 && s.nextPaymentDate != null)
                      _pdfRow(
                        'Próxima fecha de cobro',
                        DateFormatter.formatIsoDate(s.nextPaymentDate),
                      ),
                  ],
                ],
              ),
            ),
            if ((s.status == SaleStatus.pendiente ||
                    s.status == SaleStatus.enAbonos) &&
                primaryBank != null) ...[
              pw.SizedBox(height: 8),
              pw.Container(
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: softBg,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Datos para transferencia bancaria:',
                      style: pw.TextStyle(
                        fontSize: 8.5,
                        fontWeight: pw.FontWeight.bold,
                        color: accent,
                      ),
                    ),
                    pw.Text(
                      '${primaryBank.bankName} (${primaryBank.accountType}) · Cta: ${primaryBank.accountNumber} · Titular: ${primaryBank.holderName}',
                      style: const pw.TextStyle(fontSize: 8.5),
                    ),
                  ],
                ),
              ),
            ],
          ],
      ),
    );

    return doc.save();
  }

  /// Convierte la primera página de un PDF en PNG de alta nitidez (para compartir imagen por WhatsApp).
  static Future<Uint8List?> renderPdfToPng(Uint8List pdfBytes) async {
    try {
      await for (final page in Printing.raster(pdfBytes, pages: const [0], dpi: 180)) {
        return await page.toPng();
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  /// Reporte de Cierre de Compra en PDF.
  static Future<Uint8List> buildPurchaseReportPdf({
    required PurchaseSummary summary,
    required List<ProductWithStock> products,
    required List<SaleWithDetails> sales,
    required BusinessConfigRow? config,
  }) async {
    final pdfTheme = await PdfFontLoader.loadSpanishTheme();
    final doc = pw.Document(
      title: 'Reporte ${summary.purchase.name}',
      theme: pdfTheme,
    );
    final company = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;
    final accent = PdfColor.fromInt(0xFFB85472);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (ctx) => [
          pw.Text(
            '$company · Reporte de Compra',
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: accent,
            ),
          ),
          pw.Text(
            '${summary.purchase.name} (${summary.purchase.status}) · Generado: ${DateFormatter.formatDate(DateTime.now())}',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 14),
          pw.Text(
            'Resumen Financiero',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: const ['Indicador', 'Valor (USD)'],
            headerDecoration: pw.BoxDecoration(color: accent),
            headerStyle: pw.TextStyle(
              color: PdfColors.white,
              fontWeight: pw.FontWeight.bold,
              fontSize: 9,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9),
            data: [
              [
                'Inversión en mercadería',
                CurrencyFormatter.formatCents(summary.merchandiseInvestmentCents),
              ],
              [
                'Gastos adicionales de compra',
                CurrencyFormatter.formatCents(summary.additionalExpensesCents),
              ],
              [
                'Inversión Total',
                CurrencyFormatter.formatCents(summary.totalInvestmentCents),
              ],
              [
                'Ventas Efectivas (productos, sin envíos)',
                CurrencyFormatter.formatCents(summary.effectiveRevenueCents),
              ],
              [
                'Ganancia Bruta Productos',
                CurrencyFormatter.formatCents(summary.effectiveGrossProfitCents),
              ],
              [
                'Ganancia Neta Real (tras gastos adicionales)',
                CurrencyFormatter.formatCents(summary.netRealProfitCents),
              ],
              [
                'Abonos cobrados en caja',
                CurrencyFormatter.formatCents(summary.paidInstallmentsCents),
              ],
              [
                'Saldo pendiente por cobrar',
                CurrencyFormatter.formatCents(summary.pendingProductsAmountCents),
              ],
              [
                'Salidas sin venta (costo absorbido)',
                '${summary.adjustedOutUnits} u. (${CurrencyFormatter.formatCents(summary.adjustmentsCostCents)})',
              ],
              [
                'Envíos a domicilio gestionados (aparte)',
                CurrencyFormatter.formatCents(summary.shippingTotalCents),
              ],
              [
                'Inventario (Total / Vend. / Res. / Disp.)',
                '${summary.totalUnits} / ${summary.soldUnits} / ${summary.reservedUnits} / ${summary.availableUnits}',
              ],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Inventario de Productos (${products.length})',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Producto',
              'Ini.',
              'Vend.',
              'Res.',
              'Disp.',
              'Costo',
              'P. Venta',
            ],
            headerDecoration: pw.BoxDecoration(color: accent),
            headerStyle: pw.TextStyle(
              color: PdfColors.white,
              fontWeight: pw.FontWeight.bold,
              fontSize: 8.5,
            ),
            cellStyle: const pw.TextStyle(fontSize: 8.5),
            data: [
              for (final p in products)
                [
                  p.product.name,
                  '${p.product.initialQty}',
                  '${p.soldQty}',
                  '${p.reservedQty}',
                  '${p.availableQty}',
                  CurrencyFormatter.formatCents(p.product.costPriceCents),
                  CurrencyFormatter.formatCents(p.product.salePriceCents),
                ],
            ],
          ),
          if (sales.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Text(
              'Ventas Relacionadas (${sales.length})',
              style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: const [
                'Código',
                'Fecha',
                'Cliente',
                'Estado',
                'Productos',
                'Envío',
                'Total',
              ],
              headerDecoration: pw.BoxDecoration(color: accent),
              headerStyle: pw.TextStyle(
                color: PdfColors.white,
                fontWeight: pw.FontWeight.bold,
                fontSize: 8.5,
              ),
              cellStyle: const pw.TextStyle(fontSize: 8.5),
              data: [
                for (final s in sales)
                  [
                    s.sale.saleCode,
                    DateFormatter.formatIsoDate(s.sale.saleDate),
                    s.customer.name,
                    s.sale.status,
                    CurrencyFormatter.formatCents(s.sale.productsNetTotalCents),
                    CurrencyFormatter.formatCents(s.sale.shippingFeeCents),
                    CurrencyFormatter.formatCents(s.sale.grandTotalCents),
                  ],
              ],
            ),
          ],
        ],
      ),
    );

    return doc.save();
  }

  /// Reporte de Cierre de Compra en CSV (UTF-8 con BOM para abrir perfecto en Excel).
  static Uint8List buildPurchaseReportCsv({
    required PurchaseSummary summary,
    required List<ProductWithStock> products,
    required List<SaleWithDetails> sales,
  }) {
    String esc(String v) => '"${v.replaceAll('"', '""')}"';
    final buf = StringBuffer();
    buf.writeln('REPORTE DE COMPRA,${esc(summary.purchase.name)}');
    buf.writeln('Estado,${esc(summary.purchase.status)}');
    buf.writeln(
      'Inversion Mercaderia,${CurrencyFormatter.formatCents(summary.merchandiseInvestmentCents)}',
    );
    buf.writeln(
      'Gastos Adicionales,${CurrencyFormatter.formatCents(summary.additionalExpensesCents)}',
    );
    buf.writeln(
      'Inversion Total,${CurrencyFormatter.formatCents(summary.totalInvestmentCents)}',
    );
    buf.writeln(
      'Ventas Efectivas Productos,${CurrencyFormatter.formatCents(summary.effectiveRevenueCents)}',
    );
    buf.writeln(
      'Ganancia Neta Real,${CurrencyFormatter.formatCents(summary.netRealProfitCents)}',
    );
    buf.writeln(
      'Envios Domicilio (Aparte),${CurrencyFormatter.formatCents(summary.shippingTotalCents)}',
    );
    buf.writeln('');
    buf.writeln(
      'INVENTARIO: Producto,Categoria,Genero,Inicial,Vendidas,Reservadas,SalidasSinVenta,Disponible,CostoUSD,PrecioVentaUSD',
    );
    for (final p in products) {
      buf.writeln(
        '${esc(p.product.name)},${esc(p.categoryName)},${p.product.gender},'
        '${p.product.initialQty},${p.soldQty},${p.reservedQty},${p.adjustedOutQty},${p.availableQty},'
        '${(p.product.costPriceCents / 100).toStringAsFixed(2)},'
        '${(p.product.salePriceCents / 100).toStringAsFixed(2)}',
      );
    }
    buf.writeln('');
    buf.writeln(
      'VENTAS: Codigo,Fecha,Cliente,Estado,Entrega,NetoProductosUSD,EnvioUSD,TotalUSD,PagadoUSD,SaldoUSD',
    );
    for (final s in sales) {
      buf.writeln(
        '${s.sale.saleCode},${DateFormatter.formatIsoDate(s.sale.saleDate)},${esc(s.customer.name)},'
        '${s.sale.status},${s.sale.deliveryStatus},'
        '${(s.sale.productsNetTotalCents / 100).toStringAsFixed(2)},'
        '${(s.sale.shippingFeeCents / 100).toStringAsFixed(2)},'
        '${(s.sale.grandTotalCents / 100).toStringAsFixed(2)},'
        '${(s.sale.paidAmountCents / 100).toStringAsFixed(2)},'
        '${(s.sale.balanceDueCents / 100).toStringAsFixed(2)}',
      );
    }
    // UTF-8 BOM para Excel
    return Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())]);
  }

  static pw.Widget _pdfRow(
    String label,
    String value, {
    bool bold = false,
    double fontSize = 9,
  }) {
    final style = pw.TextStyle(
      fontSize: fontSize,
      fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
    );
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: style),
          pw.Text(value, style: style),
        ],
      ),
    );
  }
}
