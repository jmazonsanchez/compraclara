import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/services/receipt_and_report_service.dart';
import '../../core/services/whatsapp_service.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/app_providers.dart';
import '../../domain/models/sales_models.dart';
import 'sale_form_screen.dart';

enum SaleDetailContext { sales, collections }

/// Diálogo reutilizable de WhatsApp/Telegram filtrado por módulo (`VENTAS` o `COBROS`).
Future<void> showSaleWhatsAppDialog({
  required BuildContext context,
  required WidgetRef ref,
  required SaleWithDetails detail,
  required String targetModule,
  SaleInstallmentRow? focusInstallment,
  String? preferredTemplateKey,
}) async {
  final adminRepo = ref.read(adminRepositoryProvider);
  final config = await adminRepo.getConfig();
  final banks = await adminRepo.watchActiveBankAccounts().first;
  final allTemplates = await adminRepo.watchMessageTemplates().first;
  if (!context.mounted) return;

  final templates = allTemplates
      .where(
        (t) =>
            t.isActive &&
            TemplateModule.matches(t.targetModule, targetModule),
      )
      .toList();

  if (templates.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'No hay plantillas activas para ${TemplateModule.shortLabel(targetModule)}. '
          'Configúralas en Administración > Plantillas y WhatsApp.',
        ),
      ),
    );
    return;
  }

  final defaultKey = preferredTemplateKey ??
      (targetModule == TemplateModule.cobros
          ? switch (detail.sale.status) {
              SaleStatus.efectiva => MessageTemplateKey.saleEffective,
              SaleStatus.enAbonos => MessageTemplateKey.paymentReminder,
              _ => focusInstallment != null
                  ? MessageTemplateKey.paymentReminder
                  : (detail.sale.isInstallment
                      ? MessageTemplateKey.installmentCommitment
                      : MessageTemplateKey.paymentReminder),
            }
          : MessageTemplateKey.salePending);

  var selectedKey = templates.any((t) => t.templateKey == defaultKey)
      ? defaultKey
      : templates.first.templateKey;
  BankAccountRow? selectedBank =
      banks.where((b) => b.isPrimary).firstOrNull ?? banks.firstOrNull;

  String buildText(String key, BankAccountRow? bank) {
    final tpl = templates.where((t) => t.templateKey == key).firstOrNull ??
        templates.first;
    return WhatsAppTemplateRenderer.render(
      templateBody: tpl.body,
      saleDetail: detail,
      config: config,
      primaryBank: bank,
      focusInstallment: focusInstallment,
    );
  }

  final msgCtrl = TextEditingController(
    text: buildText(selectedKey, selectedBank),
  );

  final dialogTitle = targetModule == TemplateModule.cobros
      ? 'Enviar mensaje de cobro'
      : 'Enviar mensaje de venta';

  await showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setModalState) => AlertDialog(
        title: Text(dialogTitle),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  key: ValueKey('wa_tpl_$selectedKey'),
                  initialValue: selectedKey,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Plantilla de mensaje',
                  ),
                  items: [
                    for (final t in templates)
                      DropdownMenuItem(
                        value: t.templateKey,
                        child: Text(t.title, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    setModalState(() {
                      selectedKey = v;
                      msgCtrl.text = buildText(selectedKey, selectedBank);
                    });
                  },
                ),
                const SizedBox(height: 10),
                if (banks.isNotEmpty) ...[
                  DropdownButtonFormField<int?>(
                    key: ValueKey('wa_bank_${selectedBank?.id}'),
                    initialValue: selectedBank?.id,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Cuenta bancaria a incluir',
                    ),
                    items: [
                      for (final b in banks)
                        DropdownMenuItem<int?>(
                          value: b.id,
                          child: Text(
                            '${b.bankName} (${b.accountType}) · ${b.accountNumber}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (id) {
                      setModalState(() {
                        selectedBank =
                            banks.where((b) => b.id == id).firstOrNull;
                        msgCtrl.text = buildText(selectedKey, selectedBank);
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                ],
                TextField(
                  controller: msgCtrl,
                  maxLines: 10,
                  decoration: const InputDecoration(
                    labelText: 'Vista previa del mensaje (editable)',
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cerrar'),
          ),
          OutlinedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: msgCtrl.text));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Mensaje copiado al portapapeles.'),
                ),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copiar'),
          ),
          OutlinedButton.icon(
            onPressed: () async {
              final textToSend = msgCtrl.text;
              Navigator.of(ctx).pop();
              await ref.read(telegramServiceProvider).openAssistedChat(
                    phoneCountryCode: detail.customer.phoneCountryCode,
                    phoneNumber: detail.customer.phoneNumber ?? '',
                    usernameOrNotes: detail.customer.notes,
                    message: textToSend,
                  );
            },
            icon: const Icon(Icons.send_rounded, size: 17),
            label: const Text('Telegram'),
          ),
          FilledButton.icon(
            onPressed: () async {
              final textToSend = msgCtrl.text;
              Navigator.of(ctx).pop();
              await ref.read(whatsappServiceProvider).sendMessage(
                    phoneCountryCode: detail.customer.phoneCountryCode,
                    phoneNumber: detail.customer.phoneNumber ?? '',
                    message: textToSend,
                  );
            },
            icon: const Icon(Icons.chat_outlined, size: 18),
            label: const Text('WhatsApp'),
          ),
        ],
      ),
    ),
  );
}

class SaleDetailView extends ConsumerStatefulWidget {
  const SaleDetailView({
    super.key,
    required this.saleId,
    this.embedded = false,
    this.contextMode = SaleDetailContext.sales,
  });

  final int saleId;
  final bool embedded;
  final SaleDetailContext contextMode;

  @override
  ConsumerState<SaleDetailView> createState() => _SaleDetailViewState();
}

class _SaleDetailViewState extends ConsumerState<SaleDetailView> {
  final _picker = ImagePicker();

  Future<void> _openRegisterPaymentDialog(
    SaleWithDetails detail, {
    int? suggestedAmountCents,
    String? suggestedNote,
  }) async {
    final s = detail.sale;
    final banks =
        await ref.read(adminRepositoryProvider).watchActiveBankAccounts().first;
    if (!mounted) return;
    final initialAmount = (suggestedAmountCents ?? s.balanceDueCents)
        .clamp(0, s.balanceDueCents);
    final amountCtrl = TextEditingController(
      text: (initialAmount / 100).toStringAsFixed(2),
    );
    final notesCtrl = TextEditingController(text: suggestedNote ?? '');
    var method = PaymentMethod.efectivo;
    int? bankId;
    Uint8List? receiptBytes;
    DateTime? nextDate = s.nextPaymentDate != null
        ? DateTime.tryParse(s.nextPaymentDate!)?.toLocal()
        : DateTime.now().add(const Duration(days: 7));
    String? err;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(
            s.isInstallment ? 'Registrar abono / pago' : 'Confirmar pago total',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Saldo pendiente: ${CurrencyFormatter.formatCents(s.balanceDueCents)}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtrl,
                  readOnly: !s.isInstallment,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'Monto a pagar (USD) *',
                    helperText: s.isInstallment
                        ? 'Puedes registrar un abono parcial o liquidar el saldo'
                        : 'Esta venta requiere pago completo',
                  ),
                ),
                const SizedBox(height: 10),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: PaymentMethod.efectivo,
                      label: Text('Efectivo'),
                    ),
                    ButtonSegment(
                      value: PaymentMethod.transferencia,
                      label: Text('Transferencia'),
                    ),
                  ],
                  selected: {method},
                  onSelectionChanged: (v) =>
                      setModalState(() => method = v.first),
                ),
                if (method == PaymentMethod.transferencia) ...[
                  const SizedBox(height: 10),
                  if (banks.isNotEmpty)
                    DropdownButtonFormField<int?>(
                      initialValue: bankId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Cuenta destino (opcional)',
                      ),
                      items: [
                        const DropdownMenuItem<int?>(
                          value: null,
                          child: Text('Sin especificar'),
                        ),
                        for (final b in banks)
                          DropdownMenuItem<int?>(
                            value: b.id,
                            child: Text('${b.bankName} · ${b.accountNumber}'),
                          ),
                      ],
                      onChanged: (v) => setModalState(() => bankId = v),
                    ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await _picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (picked == null) return;
                      final raw = await picked.readAsBytes();
                      setModalState(() {
                        receiptBytes =
                            MediaStorageService.compressImageBytes(raw);
                      });
                    },
                    icon: const Icon(Icons.upload_file_rounded),
                    label: Text(
                      receiptBytes == null
                          ? 'Subir comprobante *'
                          : 'Comprobante adjunto ✓',
                    ),
                  ),
                ],
                if (s.isInstallment && detail.installments.isEmpty) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: nextDate ??
                            DateTime.now().add(const Duration(days: 7)),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) {
                        setModalState(() => nextDate = picked);
                      }
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      nextDate == null
                          ? 'Próxima fecha cobro (si queda saldo)'
                          : 'Próx. cobro: ${DateFormatter.formatDate(nextDate!)}',
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nota del pago (opcional)',
                  ),
                ),
                if (err != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    err!,
                    style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final cents = CurrencyFormatter.parseToCents(amountCtrl.text);
                if (cents == null || cents <= 0) {
                  setModalState(() => err = 'Monto inválido.');
                  return;
                }
                try {
                  String? receiptPath;
                  if (receiptBytes != null) {
                    receiptPath =
                        await ref.read(mediaStorageProvider).saveCompressedImage(
                              rawBytes: receiptBytes!,
                              folder: MediaFolder.receipts,
                            );
                  }
                  await ref.read(salesRepositoryProvider).registerPayment(
                        saleId: s.id,
                        amountCents: cents,
                        paymentMethod: method,
                        receiptImagePath: receiptPath,
                        bankAccountId: bankId,
                        nextPaymentDate: nextDate,
                        notes: notesCtrl.text,
                      );
                  ref.read(dataRevisionProvider.notifier).bump();
                  // Alerta automática silenciosa al dueño por Telegram (si está habilitado)
                  final salesRepo = ref.read(salesRepositoryProvider);
                  final tgSvc = ref.read(telegramServiceProvider);
                  unawaited(
                    salesRepo.getSaleDetail(s.id).then((updated) {
                      if (updated != null) {
                        return tgSvc.notifySaleEventSilently(
                          eventTitle: updated.sale.status == SaleStatus.efectiva
                              ? 'Pago completo confirmado'
                              : 'Abono registrado',
                          detail: updated,
                          extraLine:
                              'Monto recibido ahora: ${CurrencyFormatter.formatCents(cents)} ($method)',
                        );
                      }
                      return null;
                    }),
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                } catch (e) {
                  setModalState(
                    () => err = e.toString().replaceFirst('Bad state: ', ''),
                  );
                }
              },
              child: const Text('Guardar pago'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _sendWhatsApp(
    SaleWithDetails detail, {
    SaleInstallmentRow? focusInstallment,
    String? preferredTemplateKey,
  }) async {
    final targetModule = widget.contextMode == SaleDetailContext.collections
        ? TemplateModule.cobros
        : TemplateModule.ventas;
    await showSaleWhatsAppDialog(
      context: context,
      ref: ref,
      detail: detail,
      targetModule: targetModule,
      focusInstallment: focusInstallment,
      preferredTemplateKey: preferredTemplateKey,
    );
  }

  Future<void> _shareReceipt(
    SaleWithDetails detail, {
    required bool asPng,
  }) async {
    final adminRepo = ref.read(adminRepositoryProvider);
    final config = await adminRepo.getConfig();
    final banks = await adminRepo.watchActiveBankAccounts().first;
    final primaryBank =
        banks.where((b) => b.isPrimary).firstOrNull ?? banks.firstOrNull;
    final media = ref.read(mediaStorageProvider);

    final pdfBytes = await ReceiptAndReportService.buildSaleReceiptPdf(
      detail: detail,
      config: config,
      media: media,
      primaryBank: primaryBank,
    );

    if (asPng) {
      final pngBytes = await ReceiptAndReportService.renderPdfToPng(pdfBytes);
      if (pngBytes != null) {
        await SharePlus.instance.share(
          ShareParams(
            files: [
              XFile.fromData(
                pngBytes,
                mimeType: 'image/png',
                name: 'Nota_${detail.sale.saleCode}.png',
              ),
            ],
            subject: 'Nota de Venta ${detail.sale.saleCode}',
          ),
        );
        return;
      }
    }

    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            pdfBytes,
            mimeType: 'application/pdf',
            name: 'Nota_${detail.sale.saleCode}.pdf',
          ),
        ],
        subject: 'Nota de Venta ${detail.sale.saleCode}',
      ),
    );
  }

  Future<void> _replaceReceipt(SalePaymentRow payment) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final raw = await picked.readAsBytes();
    final newPath = await ref.read(mediaStorageProvider).saveCompressedImage(
          rawBytes: raw,
          folder: MediaFolder.receipts,
        );
    await ref.read(salesRepositoryProvider).replacePaymentReceipt(
          paymentId: payment.id,
          newReceiptPath: newPath,
        );
    ref.read(dataRevisionProvider.notifier).bump();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Comprobante reemplazado correctamente.')),
    );
  }

  Future<void> _viewReceiptZoom(String relativePath) async {
    final bytes = await ref.read(mediaStorageProvider).readBytes(relativePath);
    if (bytes == null || !mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBar(
              title: const Text('Comprobante de transferencia'),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            SizedBox(
              height: 420,
              child: InteractiveViewer(
                child: Image.memory(bytes, fit: BoxFit.contain),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmCancel(SaleWithDetails detail) async {
    final reasonCtrl = TextEditingController();
    final paid = detail.sale.paidAmountCents;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.cancel_outlined),
        title: Text('Anular venta ${detail.sale.saleCode}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Al anular se devolverá automáticamente el stock a cada compra y se actualizará el Dashboard.',
            ),
            if (paid > 0) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Atención: esta venta ya registra ${CurrencyFormatter.formatCents(paid)} cobrados/abonados. Sus pagos también serán anulados (recuerda gestionar devolución si corresponde).',
                  style: TextStyle(
                    color: Theme.of(ctx).colorScheme.onErrorContainer,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            TextField(
              controller: reasonCtrl,
              decoration: const InputDecoration(
                labelText: 'Motivo de anulación (opcional)',
                hintText: 'Ej. Devolución / Error de registro',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Volver'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Confirmar anulación'),
          ),
        ],
      ),
    );

    if (ok == true) {
      await ref.read(salesRepositoryProvider).cancelSale(
            saleId: detail.sale.id,
            reason: reasonCtrl.text,
          );
      ref.read(dataRevisionProvider.notifier).bump();
    }
  }

  @override
  Widget build(BuildContext context) {
    final allAsync = ref.watch(allSalesDetailsProvider);
    final allTemplates =
        ref.watch(messageTemplatesProvider).asData?.value ?? const [];
    final hideAmounts = ref.watch(privacyHideAmountsProvider);
    final scheme = Theme.of(context).colorScheme;
    final isCollections = widget.contextMode == SaleDetailContext.collections;
    final currentModule =
        isCollections ? TemplateModule.cobros : TemplateModule.ventas;
    final hasModuleTemplates = allTemplates.any(
      (t) => t.isActive && TemplateModule.matches(t.targetModule, currentModule),
    );

    final detail = allAsync.asData?.value
        .where((s) => s.sale.id == widget.saleId)
        .firstOrNull;
    if (detail == null) {
      const loading = Center(child: CircularProgressIndicator());
      return widget.embedded ? loading : Scaffold(appBar: AppBar(), body: loading);
    }

    final s = detail.sale;
    final isActive = s.status != SaleStatus.cancelada;

    final body = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${s.saleCode} · ${detail.customer.name}',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Chip(
                      label: Text(SaleStatus.label(s.status)),
                      backgroundColor: switch (s.status) {
                        SaleStatus.efectiva => scheme.tertiaryContainer,
                        SaleStatus.enAbonos => scheme.primaryContainer,
                        SaleStatus.cancelada => scheme.errorContainer,
                        _ => scheme.secondaryContainer,
                      },
                    ),
                  ],
                ),
                Text(
                  'Fecha: ${DateFormatter.formatIsoDate(s.saleDate)} · Método: ${s.paymentMethodSummary}',
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                if (detail.hasPendingCollection)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      s.isInstallment
                          ? 'Próxima fecha de cobro: ${DateFormatter.formatIsoDate(detail.effectiveCollectionDateIso)}'
                          : 'Fecha de cobro (pago único): ${DateFormatter.formatIsoDate(detail.effectiveCollectionDateIso)}',
                      style: TextStyle(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (isActive && !isCollections) ...[
                  const SizedBox(height: 10),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      s.deliveryStatus == DeliveryStatus.entregado
                          ? 'Pedido ENTREGADO'
                          : 'Estado de entrega: POR ENTREGAR',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      s.deliveredAt != null
                          ? 'Entregado el ${DateFormatter.formatIsoDate(s.deliveredAt)}'
                          : 'Activa cuando hayas entregado o enviado el paquete',
                    ),
                    value: s.deliveryStatus == DeliveryStatus.entregado,
                    onChanged: (v) async {
                      await ref
                          .read(salesRepositoryProvider)
                          .updateDeliveryStatus(
                            saleId: s.id,
                            deliveryStatus: v
                                ? DeliveryStatus.entregado
                                : DeliveryStatus.porEntregar,
                          );
                      ref.read(dataRevisionProvider.notifier).bump();
                    },
                  ),
                ],
                if (isActive && isCollections) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Entrega: ${DeliveryStatus.label(s.deliveryStatus)}'
                    '${s.deliveredAt != null ? ' (${DateFormatter.formatIsoDate(s.deliveredAt)})' : ''}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (isCollections &&
                        (s.status == SaleStatus.pendiente ||
                            s.status == SaleStatus.enAbonos))
                      FilledButton.icon(
                        onPressed: () => _openRegisterPaymentDialog(detail),
                        icon: const Icon(Icons.payments_outlined, size: 18),
                        label: Text(
                          s.isInstallment
                              ? 'Registrar abono'
                              : 'Confirmar pago',
                        ),
                      ),
                    if (!isCollections && s.status == SaleStatus.pendiente)
                      FilledButton.tonalIcon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => SaleFormScreen(editingSale: detail),
                          ),
                        ),
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Editar'),
                      ),
                    if (hasModuleTemplates)
                      FilledButton.tonalIcon(
                        onPressed: () => _sendWhatsApp(detail),
                        icon: const Icon(Icons.chat_outlined, size: 18),
                        label: const Text('WhatsApp'),
                      ),
                    if (!isCollections) ...[
                      OutlinedButton.icon(
                        onPressed: () => _shareReceipt(detail, asPng: true),
                        icon: const Icon(Icons.image_outlined, size: 18),
                        label: const Text('Nota PNG'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _shareReceipt(detail, asPng: false),
                        icon: const Icon(
                          Icons.picture_as_pdf_outlined,
                          size: 18,
                        ),
                        label: const Text('Nota PDF'),
                      ),
                    ],
                    if (!isCollections && isActive)
                      TextButton.icon(
                        onPressed: () => _confirmCancel(detail),
                        icon: Icon(
                          Icons.cancel_outlined,
                          size: 18,
                          color: scheme.error,
                        ),
                        label: Text(
                          'Anular',
                          style: TextStyle(color: scheme.error),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Productos (${detail.items.length})',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                for (final line in detail.items)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text('${line.item.quantity}x ${line.productName}'),
                    subtitle: Text(line.purchaseName),
                    trailing: Text(
                      CurrencyFormatter.formatCents(
                        line.item.netLineTotalCents,
                        hideAmount: hideAmounts,
                      ),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                const Divider(),
                _DetailLine(
                  'Subtotal productos',
                  CurrencyFormatter.formatCents(
                    s.productsSubtotalCents,
                    hideAmount: hideAmounts,
                  ),
                ),
                if (s.discountTotalCents > 0)
                  _DetailLine(
                    'Descuentos',
                    '-${CurrencyFormatter.formatCents(s.discountTotalCents, hideAmount: hideAmounts)}',
                  ),
                _DetailLine(
                  'Subtotal neto productos',
                  CurrencyFormatter.formatCents(
                    s.productsNetTotalCents,
                    hideAmount: hideAmounts,
                  ),
                ),
                _DetailLine(
                  'Envío a domicilio (adicional)',
                  CurrencyFormatter.formatCents(
                    s.shippingFeeCents,
                    hideAmount: hideAmounts,
                  ),
                ),
                const Divider(),
                _DetailLine(
                  'TOTAL',
                  CurrencyFormatter.formatCents(
                    s.grandTotalCents,
                    hideAmount: hideAmounts,
                  ),
                  bold: true,
                ),
                _DetailLine(
                  'Pagado / Abonado',
                  CurrencyFormatter.formatCents(
                    s.paidAmountCents,
                    hideAmount: hideAmounts,
                  ),
                ),
                _DetailLine(
                  'Saldo pendiente',
                  CurrencyFormatter.formatCents(
                    s.balanceDueCents,
                    hideAmount: hideAmounts,
                  ),
                  bold: s.balanceDueCents > 0,
                ),
              ],
            ),
          ),
        ),
        if (detail.installments.isNotEmpty) ...[
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Cronograma de Diferidos (${detail.installments.where((i) => i.status == InstallmentStatus.pagado).length}/${detail.installments.length} pagados)',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (final inst in detail.installments) ...[
                    Builder(
                      builder: (context) {
                        final isPaid = inst.status == InstallmentStatus.pagado;
                        final pendingCents =
                            (inst.amountCents - inst.paidCents)
                                .clamp(0, inst.amountCents);
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: CircleAvatar(
                            radius: 15,
                            backgroundColor: isPaid
                                ? scheme.tertiaryContainer
                                : scheme.primaryContainer,
                            child: Text(
                              '${inst.installmentNumber}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: isPaid
                                    ? scheme.onTertiaryContainer
                                    : scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          title: Text(
                            'Cuota ${inst.installmentNumber} · ${DateFormatter.formatIsoDate(inst.dueDate)}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            isPaid
                                ? 'Pagado: ${CurrencyFormatter.formatCents(inst.amountCents, hideAmount: hideAmounts)}'
                                : (inst.paidCents > 0
                                    ? 'Compromiso: ${CurrencyFormatter.formatCents(inst.amountCents, hideAmount: hideAmounts)} · Resta: ${CurrencyFormatter.formatCents(pendingCents, hideAmount: hideAmounts)}'
                                    : 'Compromiso: ${CurrencyFormatter.formatCents(inst.amountCents, hideAmount: hideAmounts)}'),
                          ),
                          trailing: isPaid
                              ? Chip(
                                  label: const Text('Pagado'),
                                  backgroundColor: scheme.tertiaryContainer,
                                )
                              : (isCollections && isActive
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (hasModuleTemplates)
                                          IconButton(
                                            tooltip:
                                                'Recordar esta cuota por WhatsApp',
                                            onPressed: () => _sendWhatsApp(
                                              detail,
                                              focusInstallment: inst,
                                              preferredTemplateKey:
                                                  MessageTemplateKey
                                                      .paymentReminder,
                                            ),
                                            icon: const Icon(
                                              Icons.chat_outlined,
                                              size: 20,
                                            ),
                                          ),
                                        FilledButton.tonal(
                                          onPressed: () =>
                                              _openRegisterPaymentDialog(
                                            detail,
                                            suggestedAmountCents: pendingCents,
                                            suggestedNote:
                                                'Cuota ${inst.installmentNumber}/${detail.installments.length}',
                                          ),
                                          child: const Text('Cobrar'),
                                        ),
                                      ],
                                    )
                                  : Chip(
                                      label: const Text('Pendiente'),
                                      backgroundColor:
                                          scheme.secondaryContainer,
                                    )),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Historial de Pagos y Comprobantes (${detail.payments.length})',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                if (detail.payments.isEmpty)
                  Text(
                    'Sin pagos registrados aún.',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  )
                else
                  for (final pay in detail.payments)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        pay.paymentMethod == PaymentMethod.efectivo
                            ? Icons.payments_outlined
                            : Icons.account_balance_outlined,
                      ),
                      title: Text(
                        '${CurrencyFormatter.formatCents(pay.amountCents, hideAmount: hideAmounts)} · ${pay.paymentMethod}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${DateFormatter.formatIsoDate(pay.paymentDate)}'
                        '${(pay.notes?.isNotEmpty ?? false) ? ' · ${pay.notes}' : ''}',
                      ),
                      trailing: pay.paymentMethod == PaymentMethod.transferencia
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (pay.receiptImagePath != null)
                                  IconButton(
                                    tooltip: 'Ver comprobante',
                                    onPressed: () => _viewReceiptZoom(
                                      pay.receiptImagePath!,
                                    ),
                                    icon: const Icon(Icons.zoom_in_rounded),
                                  ),
                                if (isCollections)
                                  IconButton(
                                    tooltip: 'Reemplazar comprobante',
                                    onPressed: () => _replaceReceipt(pay),
                                    icon: const Icon(
                                      Icons.image_search_outlined,
                                    ),
                                  ),
                              ],
                            )
                          : null,
                    ),
              ],
            ),
          ),
        ),
      ],
    );

    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isCollections ? 'Cobro · ${s.saleCode}' : 'Venta ${s.saleCode}',
        ),
      ),
      body: SafeArea(child: body),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
