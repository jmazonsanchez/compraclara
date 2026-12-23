import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

import '../../../core/config/app_env.dart';
import 'seed/dev_demo_seeder.dart';
import 'seed/production_seed.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    BusinessConfigs,
    BankAccounts,
    MessageTemplates,
    Categories,
    Purchases,
    Products,
    StockAdjustments,
    Customers,
    Sales,
    SaleItems,
    SalePayments,
    SaleInstallments,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(saleInstallments);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_sale_installments_sale '
              'ON sale_installments(sale_id, installment_number)',
            );
          }
          if (from < 3) {
            await m.addColumn(messageTemplates, messageTemplates.targetModule);
            await customStatement(
              "UPDATE message_templates SET target_module = 'VENTAS' "
              "WHERE template_key = 'SALE_PENDING'",
            );
            await customStatement(
              "UPDATE message_templates SET target_module = 'COBROS' "
              "WHERE template_key != 'SALE_PENDING'",
            );
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          if (!kIsWeb) {
            try {
              await customStatement('PRAGMA journal_mode = WAL');
            } catch (_) {
              // Ignorado en entornos en memoria o plataformas sin WAL.
            }
          }
          await ProductionSeed.seedIfNeeded(this);
          if (AppEnv.seedDemoData) {
            await DevDemoSeeder.seedIfNeeded(this);
          }
        },
      );

  Future<void> _createIndexes() async {
    const statements = [
      'CREATE INDEX IF NOT EXISTS idx_bank_accounts_active ON bank_accounts(is_deleted, is_primary)',
      'CREATE INDEX IF NOT EXISTS idx_categories_active ON categories(is_deleted, name)',
      'CREATE INDEX IF NOT EXISTS idx_purchases_status ON purchases(is_deleted, status)',
      'CREATE INDEX IF NOT EXISTS idx_purchases_category ON purchases(category_id)',
      'CREATE INDEX IF NOT EXISTS idx_products_purchase ON products(purchase_id, is_deleted)',
      'CREATE INDEX IF NOT EXISTS idx_products_search ON products(is_deleted, name)',
      'CREATE INDEX IF NOT EXISTS idx_products_catalog ON products(is_deleted, is_public_catalog)',
      'CREATE INDEX IF NOT EXISTS idx_products_category ON products(category_id)',
      'CREATE INDEX IF NOT EXISTS idx_stock_adj_product ON stock_adjustments(product_id, is_deleted)',
      'CREATE INDEX IF NOT EXISTS idx_stock_adj_purchase ON stock_adjustments(purchase_id, is_deleted)',
      'CREATE INDEX IF NOT EXISTS idx_customers_name ON customers(is_deleted, name)',
      'CREATE INDEX IF NOT EXISTS idx_customers_phone ON customers(phone_number)',
      'CREATE INDEX IF NOT EXISTS idx_customers_email ON customers(email)',
      'CREATE INDEX IF NOT EXISTS idx_sales_status ON sales(status, sale_date)',
      'CREATE INDEX IF NOT EXISTS idx_sales_delivery ON sales(delivery_status, status)',
      'CREATE INDEX IF NOT EXISTS idx_sales_next_pay ON sales(status, next_payment_date)',
      'CREATE INDEX IF NOT EXISTS idx_sales_customer ON sales(customer_id)',
      'CREATE INDEX IF NOT EXISTS idx_sales_channel ON sales(channel)',
      'CREATE INDEX IF NOT EXISTS idx_sale_items_sale ON sale_items(sale_id)',
      'CREATE INDEX IF NOT EXISTS idx_sale_items_purchase ON sale_items(purchase_id)',
      'CREATE INDEX IF NOT EXISTS idx_sale_items_product ON sale_items(product_id)',
      'CREATE INDEX IF NOT EXISTS idx_sale_payments_sale ON sale_payments(sale_id, is_deleted)',
      'CREATE INDEX IF NOT EXISTS idx_sale_payments_date ON sale_payments(payment_date, is_deleted)',
      'CREATE INDEX IF NOT EXISTS idx_sale_installments_sale ON sale_installments(sale_id, installment_number)',
    ];
    for (final sql in statements) {
      await customStatement(sql);
    }
  }

  /// Resumen de diagnóstico rápido para verificar tablas e integridad en Fase 0.
  Future<Map<String, int>> getTableCounts() async {
    final configs = await select(businessConfigs).get();
    final cats = await select(categories).get();
    final tpls = await select(messageTemplates).get();
    final purch = await select(purchases).get();
    final prods = await select(products).get();
    final custs = await select(customers).get();
    final sls = await select(sales).get();
    return {
      'business_config': configs.length,
      'categories': cats.length,
      'message_templates': tpls.length,
      'purchases': purch.length,
      'products': prods.length,
      'customers': custs.length,
      'sales': sls.length,
    };
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'compraclara_db',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
