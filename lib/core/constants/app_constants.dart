/// Constantes de dominio y valores válidos para columnas CHECK en SQLite.
abstract final class AppConstants {
  static const String appName = 'Compra Clara';
  static const String appVersion = '1.5.0';
  static const String appBuildNumber = '8';
  static const String appFullVersion = 'v$appVersion (Build $appBuildNumber)';
  static const int maxInstallments = 6;
  static const String defaultCurrencyCode = 'USD';
  static const String defaultCurrencySymbol = r'$';
  static const String defaultCountryName = 'Ecuador';
  static const String defaultPhoneCountryCode = '+593';
  static const int defaultReminderHour = 9;
  static const int maxAutoBackupsToKeep = 5;
  static const int maxImageDimensionPx = 1280;
  static const int jpegQuality = 80;
}

abstract final class PurchaseStatus {
  static const String habilitada = 'HABILITADA';
  static const String completada = 'COMPLETADA';
  static const String anulada = 'ANULADA';

  static const List<String> all = [habilitada, completada, anulada];
}

abstract final class ProductGender {
  static const String mujer = 'MUJER';
  static const String hombre = 'HOMBRE';
  static const String unisex = 'UNISEX';

  static const List<String> all = [mujer, hombre, unisex];
}

abstract final class StockAdjustmentType {
  static const String usoPropio = 'USO_PROPIO';
  static const String regalo = 'REGALO';
  static const String mermaDanado = 'MERMA_DANADO';

  static const List<String> all = [usoPropio, regalo, mermaDanado];
}

abstract final class SaleStatus {
  static const String pendiente = 'PENDIENTE';
  static const String enAbonos = 'EN_ABONOS';
  static const String efectiva = 'EFECTIVA';
  static const String cancelada = 'CANCELADA';

  static const List<String> all = [pendiente, enAbonos, efectiva, cancelada];
  static const List<String> stockReserving = [pendiente, enAbonos, efectiva];

  static String label(String status) => switch (status) {
        pendiente => 'Pendiente',
        enAbonos => 'En Abonos',
        efectiva => 'Efectiva',
        cancelada => 'Anulada',
        _ => status,
      };
}

abstract final class DeliveryStatus {
  static const String porEntregar = 'POR_ENTREGAR';
  static const String entregado = 'ENTREGADO';

  static const List<String> all = [porEntregar, entregado];

  static String label(String status) => switch (status) {
        entregado => 'Entregado',
        _ => 'Por Entregar',
      };
}

abstract final class SaleChannel {
  static const String adminLocal = 'ADMIN_LOCAL';
  static const String webStore = 'WEB_STORE';

  static const List<String> all = [adminLocal, webStore];
}

abstract final class PaymentMethod {
  static const String efectivo = 'EFECTIVO';
  static const String transferencia = 'TRANSFERENCIA';
  static const String mixto = 'MIXTO';
  static const String porDefinir = 'POR_DEFINIR';

  static const List<String> paymentValues = [efectivo, transferencia];
  static const List<String> summaryValues = [
    efectivo,
    transferencia,
    mixto,
    porDefinir,
  ];
}

abstract final class OrderDiscountType {
  static const String none = 'NONE';
  static const String fixed = 'FIXED';
  static const String percent = 'PERCENT';

  static const List<String> all = [none, fixed, percent];
}

abstract final class TemplateModule {
  static const String ventas = 'VENTAS';
  static const String cobros = 'COBROS';
  static const String ambos = 'AMBOS';

  static const List<String> all = [ventas, cobros, ambos];

  static String label(String module) => switch (module) {
        ventas => 'Ventas',
        cobros => 'Cobros',
        ambos => 'Ambos (Ventas y Cobros)',
        _ => module,
      };

  static String shortLabel(String module) => switch (module) {
        ventas => 'Ventas',
        cobros => 'Cobros',
        ambos => 'Ambos',
        _ => module,
      };

  static bool matches(String templateModule, String targetModule) =>
      templateModule == ambos || templateModule == targetModule;
}

abstract final class MessageTemplateKey {
  static const String salePending = 'SALE_PENDING';
  static const String salePartialConfirm = 'SALE_PARTIAL_CONFIRM';
  static const String saleEffective = 'SALE_EFFECTIVE';
  static const String paymentReminder = 'PAYMENT_REMINDER';
  static const String installmentCommitment = 'INSTALLMENT_COMMITMENT';

  static const Set<String> builtInKeys = {
    salePending,
    salePartialConfirm,
    saleEffective,
    paymentReminder,
    installmentCommitment,
  };

  static bool isBuiltIn(String key) => builtInKeys.contains(key);

  static String defaultModuleFor(String key) => switch (key) {
        salePending => TemplateModule.ventas,
        _ => TemplateModule.cobros,
      };
}

abstract final class InstallmentStatus {
  static const String pendiente = 'PENDIENTE';
  static const String pagado = 'PAGADO';
}
