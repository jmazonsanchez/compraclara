// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

/// 1. Configuración única (Singleton id = 1) de CompraClara.
@DataClassName('BusinessConfigRow')
class BusinessConfigs extends Table {
  @override
  String get tableName => 'business_config';

  IntColumn get id => integer()
      .withDefault(const Constant(1))
      .check(id.equals(1))();

  @override
  Set<Column> get primaryKey => {id};
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get companyName => text().withDefault(const Constant(''))();
  TextColumn get logoPath => text().nullable()();
  TextColumn get countryName =>
      text().withDefault(const Constant('Ecuador'))();
  TextColumn get phoneCountryCode =>
      text().withDefault(const Constant('+593'))();
  TextColumn get phoneNumber => text().withDefault(const Constant(''))();
  TextColumn get currencyCode => text().withDefault(const Constant('USD'))();
  TextColumn get address => text().nullable()();
  TextColumn get socialLinks => text().nullable()();
  TextColumn get thankYouMessage => text().withDefault(
        const Constant('¡Gracias por tu compra! Esperamos verte pronto.'),
      )();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get themePaletteId =>
      text().withDefault(const Constant('pastel_rose'))();
  BoolColumn get securityEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get securityRecoveryQuestion => text().nullable()();
  IntColumn get autoLockSeconds => integer().withDefault(const Constant(60))();
  BoolColumn get privacyHideAmounts =>
      boolean().withDefault(const Constant(false))();
  IntColumn get autoBackupFrequencyDays =>
      integer().withDefault(const Constant(7))();
  TextColumn get lastBackupAt => text().nullable()();
  IntColumn get reminderHour => integer().withDefault(const Constant(9))();
  TextColumn get updatedAt => text()();
}

/// 2. Cuentas bancarias del negocio para transferencias.
@DataClassName('BankAccountRow')
class BankAccounts extends Table {
  @override
  String get tableName => 'bank_accounts';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get bankName => text()();
  TextColumn get accountType => text().withDefault(const Constant('Ahorros'))();
  TextColumn get accountNumber => text()();
  TextColumn get holderName => text()();
  TextColumn get holderIdDoc => text().nullable()();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 3. Plantillas editables de mensajes WhatsApp (Fase 1 asistida y Fase 2 Cloud API).
@DataClassName('MessageTemplateRow')
class MessageTemplates extends Table {
  @override
  String get tableName => 'message_templates';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get templateKey => text().unique()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get targetModule => text()
      .withDefault(const Constant('COBROS'))
      .check(targetModule.isIn(const ['VENTAS', 'COBROS', 'AMBOS']))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get updatedAt => text()();
}

/// 4. Categorías administrables (Blusas, Faldas, Ropa, Lencería, Accesorios, Belleza...).
@DataClassName('CategoryRow')
class Categories extends Table {
  @override
  String get tableName => 'categories';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get name => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 5. Compras / Lotes de mercadería.
@DataClassName('PurchaseRow')
class Purchases extends Table {
  @override
  String get tableName => 'purchases';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get sequenceNumber => integer().unique()();
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.restrict)();
  TextColumn get name => text()();
  TextColumn get purchaseDate => text()();
  TextColumn get status => text()
      .withDefault(const Constant('HABILITADA'))
      .check(status.isIn(const ['HABILITADA', 'COMPLETADA', 'ANULADA']))();
  BoolColumn get allowsPartialPayments =>
      boolean().withDefault(const Constant(false))();
  IntColumn get additionalExpensesCents => integer()
      .withDefault(const Constant(0))
      .check(additionalExpensesCents.isBiggerOrEqualValue(0))();
  TextColumn get additionalExpensesNote => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 6. Productos por Compra.
@DataClassName('ProductRow')
class Products extends Table {
  @override
  String get tableName => 'products';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get purchaseId =>
      integer().references(Purchases, #id, onDelete: KeyAction.restrict)();
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.restrict)();
  TextColumn get sku => text().nullable()();
  TextColumn get name => text()();
  TextColumn get gender => text()
      .withDefault(const Constant('MUJER'))
      .check(gender.isIn(const ['MUJER', 'HOMBRE', 'UNISEX']))();
  TextColumn get size => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get brand => text().nullable()();
  IntColumn get initialQty => integer()
      .withDefault(const Constant(1))
      .check(initialQty.isBiggerThanValue(0))();
  IntColumn get costPriceCents =>
      integer().check(costPriceCents.isBiggerOrEqualValue(0))();
  IntColumn get salePriceCents =>
      integer().check(salePriceCents.isBiggerOrEqualValue(0))();
  BoolColumn get isPublicCatalog =>
      boolean().withDefault(const Constant(true))();
  TextColumn get imagePath => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 7. Salidas sin venta (Uso propio, Regalo, Merma / Dañado).
@DataClassName('StockAdjustmentRow')
class StockAdjustments extends Table {
  @override
  String get tableName => 'stock_adjustments';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get purchaseId =>
      integer().references(Purchases, #id, onDelete: KeyAction.restrict)();
  IntColumn get productId =>
      integer().references(Products, #id, onDelete: KeyAction.restrict)();
  TextColumn get adjustmentType => text().check(
        adjustmentType.isIn(const ['USO_PROPIO', 'REGALO', 'MERMA_DANADO']),
      )();
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  IntColumn get unitCostSnapshotCents =>
      integer().check(unitCostSnapshotCents.isBiggerOrEqualValue(0))();
  TextColumn get reason => text().nullable()();
  TextColumn get adjustmentDate => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 8. Directorio local de Clientes.
@DataClassName('CustomerRow')
class Customers extends Table {
  @override
  String get tableName => 'customers';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get name => text()();
  TextColumn get phoneCountryCode =>
      text().withDefault(const Constant('+593'))();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 9. Cabecera de Ventas (multi-compra, pagos en sale_payments).
@DataClassName('SaleRow')
class Sales extends Table {
  @override
  String get tableName => 'sales';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get saleCode => text().unique()();
  IntColumn get customerId =>
      integer().references(Customers, #id, onDelete: KeyAction.restrict)();
  TextColumn get channel => text()
      .withDefault(const Constant('ADMIN_LOCAL'))
      .check(channel.isIn(const ['ADMIN_LOCAL', 'WEB_STORE']))();
  TextColumn get saleDate => text()();
  TextColumn get status => text()
      .withDefault(const Constant('PENDIENTE'))
      .check(
        status.isIn(const ['PENDIENTE', 'EN_ABONOS', 'EFECTIVA', 'CANCELADA']),
      )();
  TextColumn get deliveryStatus => text()
      .withDefault(const Constant('POR_ENTREGAR'))
      .check(deliveryStatus.isIn(const ['POR_ENTREGAR', 'ENTREGADO']))();
  TextColumn get deliveredAt => text().nullable()();
  BoolColumn get isInstallment =>
      boolean().withDefault(const Constant(false))();
  TextColumn get nextPaymentDate => text().nullable()();
  TextColumn get paymentMethodSummary => text()
      .withDefault(const Constant('POR_DEFINIR'))
      .check(
        paymentMethodSummary.isIn(
          const ['EFECTIVO', 'TRANSFERENCIA', 'MIXTO', 'POR_DEFINIR'],
        ),
      )();
  TextColumn get orderDiscountType => text()
      .withDefault(const Constant('NONE'))
      .check(orderDiscountType.isIn(const ['NONE', 'FIXED', 'PERCENT']))();
  RealColumn get orderDiscountValue => real().withDefault(const Constant(0))();
  IntColumn get productsSubtotalCents => integer()
      .withDefault(const Constant(0))
      .check(productsSubtotalCents.isBiggerOrEqualValue(0))();
  IntColumn get discountTotalCents => integer()
      .withDefault(const Constant(0))
      .check(discountTotalCents.isBiggerOrEqualValue(0))();
  IntColumn get productsNetTotalCents => integer()
      .withDefault(const Constant(0))
      .check(productsNetTotalCents.isBiggerOrEqualValue(0))();
  IntColumn get shippingFeeCents => integer()
      .withDefault(const Constant(0))
      .check(shippingFeeCents.isBiggerOrEqualValue(0))();
  IntColumn get grandTotalCents => integer()
      .withDefault(const Constant(0))
      .check(grandTotalCents.isBiggerOrEqualValue(0))();
  IntColumn get paidAmountCents => integer()
      .withDefault(const Constant(0))
      .check(paidAmountCents.isBiggerOrEqualValue(0))();
  IntColumn get balanceDueCents => integer()
      .withDefault(const Constant(0))
      .check(balanceDueCents.isBiggerOrEqualValue(0))();
  TextColumn get notes => text().nullable()();
  TextColumn get confirmedAt => text().nullable()();
  TextColumn get cancellationReason => text().nullable()();
  TextColumn get cancelledAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 10. Líneas de productos de cada Venta (puente multi-compra).
@DataClassName('SaleItemRow')
class SaleItems extends Table {
  @override
  String get tableName => 'sale_items';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get saleId =>
      integer().references(Sales, #id, onDelete: KeyAction.restrict)();
  IntColumn get purchaseId =>
      integer().references(Purchases, #id, onDelete: KeyAction.restrict)();
  IntColumn get productId =>
      integer().references(Products, #id, onDelete: KeyAction.restrict)();
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  IntColumn get unitCostSnapshotCents =>
      integer().check(unitCostSnapshotCents.isBiggerOrEqualValue(0))();
  IntColumn get originalUnitPriceCents =>
      integer().check(originalUnitPriceCents.isBiggerOrEqualValue(0))();
  IntColumn get finalUnitPriceCents =>
      integer().check(finalUnitPriceCents.isBiggerOrEqualValue(0))();
  IntColumn get itemDiscountCents => integer()
      .withDefault(const Constant(0))
      .check(itemDiscountCents.isBiggerOrEqualValue(0))();
  IntColumn get proratedOrderDiscountCents => integer()
      .withDefault(const Constant(0))
      .check(proratedOrderDiscountCents.isBiggerOrEqualValue(0))();
  IntColumn get netLineTotalCents =>
      integer().check(netLineTotalCents.isBiggerOrEqualValue(0))();
  IntColumn get lineProfitCents => integer()();
}

/// 11. Pagos y Abonos (Fuente única de verdad del dinero cobrado y comprobantes).
@DataClassName('SalePaymentRow')
class SalePayments extends Table {
  @override
  String get tableName => 'sale_payments';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get saleId =>
      integer().references(Sales, #id, onDelete: KeyAction.restrict)();
  IntColumn get bankAccountId => integer()
      .nullable()
      .references(BankAccounts, #id, onDelete: KeyAction.setNull)();
  TextColumn get paymentDate => text()();
  IntColumn get amountCents =>
      integer().check(amountCents.isBiggerThanValue(0))();
  TextColumn get paymentMethod => text()
      .check(paymentMethod.isIn(const ['EFECTIVO', 'TRANSFERENCIA']))();
  TextColumn get receiptImagePath => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get deletedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}

/// 12. Cronograma de Abonos / Diferidos comprometidos por Venta (hasta 6 cuotas).
@DataClassName('SaleInstallmentRow')
class SaleInstallments extends Table {
  @override
  String get tableName => 'sale_installments';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get saleId =>
      integer().references(Sales, #id, onDelete: KeyAction.restrict)();
  IntColumn get installmentNumber =>
      integer().check(installmentNumber.isBiggerThanValue(0))();
  TextColumn get dueDate => text()();
  IntColumn get amountCents =>
      integer().check(amountCents.isBiggerThanValue(0))();
  IntColumn get paidCents => integer()
      .withDefault(const Constant(0))
      .check(paidCents.isBiggerOrEqualValue(0))();
  TextColumn get status => text()
      .withDefault(const Constant('PENDIENTE'))
      .check(status.isIn(const ['PENDIENTE', 'PAGADO']))();
  TextColumn get paidAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
}
