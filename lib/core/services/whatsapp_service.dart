import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/database/app_database.dart';
import '../../domain/models/sales_models.dart';
import '../constants/app_constants.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';

/// Contrato desacoplado de notificaciones WhatsApp (Arquitectura en 2 Fases):
/// - Fase 1 (activa): [AssistedWhatsAppService] (envío asistido en 1 toque vía `wa.me`).
/// - Fase 2 (maquetada): [WhatsAppCloudApiService] (automatización futura vía Meta Cloud API).
abstract class WhatsAppNotificationService {
  Future<bool> sendMessage({
    required String phoneCountryCode,
    required String phoneNumber,
    required String message,
  });
}

/// Implementación Fase 1 (100% local, sin servidor ni riesgo de baneo):
/// abre WhatsApp / WhatsApp Business directamente en el chat del cliente con el
/// mensaje ya redactado para enviar con 1 toque.
class AssistedWhatsAppService implements WhatsAppNotificationService {
  static String normalizePhoneForWaMe(String countryCode, String number) {
    final codeDigits = countryCode.replaceAll(RegExp(r'[^0-9]'), '');
    var phoneDigits = number.replaceAll(RegExp(r'[^0-9]'), '');
    // En Ecuador (y gran parte de LATAM), si el celular empieza con 0 (099...), se quita el 0 inicial.
    if (phoneDigits.startsWith('0') && codeDigits.isNotEmpty) {
      phoneDigits = phoneDigits.substring(1);
    }
    if (phoneDigits.startsWith(codeDigits) && codeDigits.isNotEmpty) {
      return phoneDigits;
    }
    return '$codeDigits$phoneDigits';
  }

  @override
  Future<bool> sendMessage({
    required String phoneCountryCode,
    required String phoneNumber,
    required String message,
  }) async {
    final normalized = normalizePhoneForWaMe(phoneCountryCode, phoneNumber);
    if (normalized.isEmpty) {
      await SharePlus.instance.share(ShareParams(text: message));
      return true;
    }

    final uri = Uri.parse(
      'https://wa.me/$normalized?text=${Uri.encodeComponent(message)}',
    );
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return true;
    } catch (_) {
      // Fallback al menú compartir del sistema si el entorno no tiene WhatsApp instalado.
    }
    await SharePlus.instance.share(ShareParams(text: message));
    return false;
  }
}

/// Stub maquetado para Fase 2 (Actualización Futura — Meta WhatsApp Business Cloud API).
class WhatsAppCloudApiService implements WhatsAppNotificationService {
  const WhatsAppCloudApiService({
    this.phoneNumberId,
    this.accessToken,
  });

  final String? phoneNumberId;
  final String? accessToken;

  @override
  Future<bool> sendMessage({
    required String phoneCountryCode,
    required String phoneNumber,
    required String message,
  }) async {
    throw UnimplementedError(
      'WhatsApp Cloud API se habilitará en una actualización futura '
      'cuando se configure el backend y número oficial de Meta.',
    );
  }
}

/// Renderizador de plantillas con variables dinámicas de venta, diferidos y datos bancarios.
abstract final class WhatsAppTemplateRenderer {
  static String render({
    required String templateBody,
    required SaleWithDetails saleDetail,
    required BusinessConfigRow? config,
    BankAccountRow? primaryBank,
    SaleInstallmentRow? focusInstallment,
  }) {
    final businessName = (config?.companyName.isNotEmpty ?? false)
        ? config!.companyName
        : AppConstants.appName;

    final detailLines = saleDetail.items
        .map(
          (i) =>
              '• ${i.item.quantity}x ${i.productName} (${CurrencyFormatter.formatCents(i.item.netLineTotalCents)})',
        )
        .join('\n');

    final bankBlock = primaryBank == null
        ? '_(Registra tu cuenta bancaria en Admin > Cuentas Bancarias)_'
        : '🏦 *Datos para transferencia:*\n'
            '• Banco: ${primaryBank.bankName}\n'
            '• Tipo de cuenta: ${primaryBank.accountType}\n'
            '• Número de cuenta: ${primaryBank.accountNumber}\n'
            '• Titular: ${primaryBank.holderName}'
            '${(primaryBank.holderIdDoc?.isNotEmpty ?? false) ? '\n• Cédula / RUC: ${primaryBank.holderIdDoc}' : ''}';

    final s = saleDetail.sale;
    final targetInst = focusInstallment ?? saleDetail.nextPendingInstallment;
    final totalInstallments = saleDetail.installments.length;

    final commitmentDateIso = targetInst?.dueDate ?? s.nextPaymentDate;
    final commitmentAmountCents = targetInst != null
        ? (targetInst.amountCents - targetInst.paidCents)
            .clamp(0, targetInst.amountCents)
        : s.balanceDueCents;
    final installmentLabel = targetInst != null && totalInstallments > 0
        ? 'Cuota ${targetInst.installmentNumber} de $totalInstallments'
        : 'Abono pendiente';

    final scheduleLines = saleDetail.installments.isEmpty
        ? '• Pago pendiente: ${DateFormatter.formatIsoDate(s.nextPaymentDate)} — ${CurrencyFormatter.formatCents(s.balanceDueCents)}'
        : saleDetail.installments.map((inst) {
            final statusMark =
                inst.status == InstallmentStatus.pagado ? '✅ Pagado' : '⏳ Pendiente';
            return '• Cuota ${inst.installmentNumber}/$totalInstallments (${DateFormatter.formatIsoDate(inst.dueDate)}): ${CurrencyFormatter.formatCents(inst.amountCents)} — $statusMark';
          }).join('\n');

    return templateBody
        .replaceAll('{negocio}', businessName)
        .replaceAll('{cliente}', saleDetail.customer.name)
        .replaceAll('{detalle}', detailLines)
        .replaceAll(
          '{subtotal}',
          CurrencyFormatter.formatCents(s.productsSubtotalCents),
        )
        .replaceAll(
          '{descuento}',
          CurrencyFormatter.formatCents(s.discountTotalCents),
        )
        .replaceAll('{envio}', CurrencyFormatter.formatCents(s.shippingFeeCents))
        .replaceAll('{total}', CurrencyFormatter.formatCents(s.grandTotalCents))
        .replaceAll(
          '{abonado}',
          CurrencyFormatter.formatCents(s.paidAmountCents),
        )
        .replaceAll(
          '{saldo}',
          CurrencyFormatter.formatCents(s.balanceDueCents),
        )
        .replaceAll(
          '{fecha_cobro}',
          DateFormatter.formatIsoDate(commitmentDateIso),
        )
        .replaceAll(
          '{fecha_compromiso}',
          DateFormatter.formatIsoDate(commitmentDateIso),
        )
        .replaceAll(
          '{monto_compromiso}',
          CurrencyFormatter.formatCents(commitmentAmountCents),
        )
        .replaceAll(
          '{monto_cuota}',
          CurrencyFormatter.formatCents(commitmentAmountCents),
        )
        .replaceAll('{numero_cuota}', installmentLabel)
        .replaceAll('{cronograma_diferidos}', scheduleLines)
        .replaceAll('{datos_bancarios}', bankBlock)
        .replaceAll('{banco}', primaryBank?.bankName ?? '-')
        .replaceAll('{tipo_cuenta}', primaryBank?.accountType ?? '-')
        .replaceAll('{numero_cuenta}', primaryBank?.accountNumber ?? '-')
        .replaceAll('{titular}', primaryBank?.holderName ?? '-')
        .replaceAll('{cedula}', primaryBank?.holderIdDoc ?? '-')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();
  }
}
