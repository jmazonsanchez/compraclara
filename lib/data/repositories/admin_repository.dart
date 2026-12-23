import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/date_formatter.dart';
import '../database/app_database.dart';

class TrashSnapshot {
  const TrashSnapshot({
    required this.categories,
    required this.bankAccounts,
    required this.customers,
    required this.purchases,
    required this.products,
  });

  final List<CategoryRow> categories;
  final List<BankAccountRow> bankAccounts;
  final List<CustomerRow> customers;
  final List<PurchaseRow> purchases;
  final List<ProductRow> products;

  int get totalCount =>
      categories.length +
      bankAccounts.length +
      customers.length +
      purchases.length +
      products.length;
}

class AdminRepository {
  AdminRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  // ======================== BUSINESS CONFIG ========================

  Stream<BusinessConfigRow?> watchConfig() {
    return (_db.select(_db.businessConfigs)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  Future<BusinessConfigRow?> getConfig() {
    return (_db.select(_db.businessConfigs)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
  }

  Future<void> completeOnboarding({
    required String companyName,
    String? logoPath,
    required String countryName,
    required String phoneCountryCode,
    required String phoneNumber,
    String? address,
    String? socialLinks,
    required String themeMode,
    required String themePaletteId,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        onboardingCompleted: const Value(true),
        companyName: Value(companyName.trim()),
        logoPath: Value(logoPath),
        countryName: Value(countryName.trim()),
        phoneCountryCode: Value(phoneCountryCode.trim()),
        phoneNumber: Value(phoneNumber.trim()),
        address: Value(_nullIfBlank(address)),
        socialLinks: Value(_nullIfBlank(socialLinks)),
        themeMode: Value(themeMode),
        themePaletteId: Value(themePaletteId),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> updateCompanyProfile({
    required String companyName,
    String? logoPath,
    bool updateLogo = false,
    required String countryName,
    required String phoneCountryCode,
    required String phoneNumber,
    String? address,
    String? socialLinks,
    required String thankYouMessage,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        companyName: Value(companyName.trim()),
        logoPath: updateLogo ? Value(logoPath) : const Value.absent(),
        countryName: Value(countryName.trim()),
        phoneCountryCode: Value(phoneCountryCode.trim()),
        phoneNumber: Value(phoneNumber.trim()),
        address: Value(_nullIfBlank(address)),
        socialLinks: Value(_nullIfBlank(socialLinks)),
        thankYouMessage: Value(thankYouMessage.trim()),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> updateTheme({
    String? themeMode,
    String? themePaletteId,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        themeMode: themeMode != null ? Value(themeMode) : const Value.absent(),
        themePaletteId: themePaletteId != null
            ? Value(themePaletteId)
            : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> updatePrivacyHideAmounts(bool hidden) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        privacyHideAmounts: Value(hidden),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> updateSecuritySettings({
    bool? securityEnabled,
    bool? biometricEnabled,
    String? recoveryQuestion,
    bool clearRecoveryQuestion = false,
    int? autoLockSeconds,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.businessConfigs)..where((t) => t.id.equals(1))).write(
      BusinessConfigsCompanion(
        securityEnabled: securityEnabled != null
            ? Value(securityEnabled)
            : const Value.absent(),
        biometricEnabled: biometricEnabled != null
            ? Value(biometricEnabled)
            : const Value.absent(),
        securityRecoveryQuestion: clearRecoveryQuestion
            ? const Value(null)
            : (recoveryQuestion != null
                ? Value(recoveryQuestion.trim())
                : const Value.absent()),
        autoLockSeconds: autoLockSeconds != null
            ? Value(autoLockSeconds)
            : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  // ======================== CATEGORIES ========================

  Stream<List<CategoryRow>> watchActiveCategories() {
    return (_db.select(_db.categories)
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<int> createCategory(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) {
      throw ArgumentError('El nombre de la categoría es obligatorio.');
    }
    final active = await (_db.select(
      _db.categories,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final duplicate = active.any(
      (c) => c.name.trim().toLowerCase() == clean.toLowerCase(),
    );
    if (duplicate) {
      throw StateError('Ya existe una categoría activa llamada "$clean".');
    }

    final now = DateFormatter.nowIsoUtc();
    return _db.into(_db.categories).insert(
          CategoriesCompanion.insert(
            uuid: _uuid.v4(),
            name: clean,
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateCategory(int id, String name) async {
    final clean = name.trim();
    if (clean.isEmpty) {
      throw ArgumentError('El nombre de la categoría es obligatorio.');
    }
    final active = await (_db.select(
      _db.categories,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final duplicate = active.any(
      (c) => c.id != id && c.name.trim().toLowerCase() == clean.toLowerCase(),
    );
    if (duplicate) {
      throw StateError('Ya existe otra categoría activa llamada "$clean".');
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(
        name: Value(clean),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> softDeleteCategory(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  // ======================== BANK ACCOUNTS ========================

  Stream<List<BankAccountRow>> watchActiveBankAccounts() {
    return (_db.select(_db.bankAccounts)
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([
            (t) => OrderingTerm.desc(t.isPrimary),
            (t) => OrderingTerm.asc(t.bankName),
          ]))
        .watch();
  }

  Future<int> saveBankAccount({
    int? id,
    required String bankName,
    required String accountType,
    required String accountNumber,
    required String holderName,
    String? holderIdDoc,
    required bool isPrimary,
  }) async {
    final now = DateFormatter.nowIsoUtc();
    return _db.transaction(() async {
      final activeCount = await (_db.select(
        _db.bankAccounts,
      )..where((t) => t.isDeleted.equals(false)))
          .get();

      final effectivePrimary =
          isPrimary || (id == null && activeCount.isEmpty);

      if (effectivePrimary) {
        await (_db.update(_db.bankAccounts)
              ..where((t) => t.isDeleted.equals(false)))
            .write(const BankAccountsCompanion(isPrimary: Value(false)));
      }

      if (id == null) {
        return _db.into(_db.bankAccounts).insert(
              BankAccountsCompanion.insert(
                uuid: _uuid.v4(),
                bankName: bankName.trim(),
                accountType: Value(accountType.trim()),
                accountNumber: accountNumber.trim(),
                holderName: holderName.trim(),
                holderIdDoc: Value(_nullIfBlank(holderIdDoc)),
                isPrimary: Value(effectivePrimary),
                createdAt: now,
                updatedAt: now,
              ),
            );
      } else {
        await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id)))
            .write(
          BankAccountsCompanion(
            bankName: Value(bankName.trim()),
            accountType: Value(accountType.trim()),
            accountNumber: Value(accountNumber.trim()),
            holderName: Value(holderName.trim()),
            holderIdDoc: Value(_nullIfBlank(holderIdDoc)),
            isPrimary: Value(effectivePrimary),
            updatedAt: Value(now),
          ),
        );
        return id;
      }
    });
  }

  Future<void> setPrimaryBankAccount(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await _db.transaction(() async {
      await (_db.update(_db.bankAccounts)
            ..where((t) => t.isDeleted.equals(false)))
          .write(const BankAccountsCompanion(isPrimary: Value(false)));
      await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
        BankAccountsCompanion(
          isPrimary: const Value(true),
          updatedAt: Value(now),
        ),
      );
    });
  }

  Future<void> softDeleteBankAccount(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
      BankAccountsCompanion(
        isPrimary: const Value(false),
        isDeleted: const Value(true),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  // ======================== CUSTOMERS ========================

  Stream<List<CustomerRow>> watchActiveCustomers() {
    return (_db.select(_db.customers)
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<int> saveCustomer({
    int? id,
    required String name,
    required String phoneCountryCode,
    String? phoneNumber,
    String? email,
    String? address,
    String? notes,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre del cliente es obligatorio.');
    }
    final now = DateFormatter.nowIsoUtc();
    if (id == null) {
      return _db.into(_db.customers).insert(
            CustomersCompanion.insert(
              uuid: _uuid.v4(),
              name: cleanName,
              phoneCountryCode: Value(phoneCountryCode.trim()),
              phoneNumber: Value(_nullIfBlank(phoneNumber)),
              email: Value(_nullIfBlank(email)),
              address: Value(_nullIfBlank(address)),
              notes: Value(_nullIfBlank(notes)),
              createdAt: now,
              updatedAt: now,
            ),
          );
    } else {
      await (_db.update(_db.customers)..where((t) => t.id.equals(id))).write(
        CustomersCompanion(
          name: Value(cleanName),
          phoneCountryCode: Value(phoneCountryCode.trim()),
          phoneNumber: Value(_nullIfBlank(phoneNumber)),
          email: Value(_nullIfBlank(email)),
          address: Value(_nullIfBlank(address)),
          notes: Value(_nullIfBlank(notes)),
          updatedAt: Value(now),
        ),
      );
      return id;
    }
  }

  Future<void> softDeleteCustomer(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.customers)..where((t) => t.id.equals(id))).write(
      CustomersCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  // ======================== MESSAGE TEMPLATES ========================

  Stream<List<MessageTemplateRow>> watchMessageTemplates() {
    return (_db.select(_db.messageTemplates)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
  }

  Future<int> createMessageTemplate({
    required String title,
    required String body,
    required String targetModule,
    bool isActive = true,
  }) async {
    final cleanTitle = title.trim();
    final cleanBody = body.trim();
    if (cleanTitle.isEmpty) {
      throw ArgumentError('El título de la plantilla es obligatorio.');
    }
    if (cleanBody.isEmpty) {
      throw ArgumentError('El cuerpo del mensaje es obligatorio.');
    }
    if (!TemplateModule.all.contains(targetModule)) {
      throw ArgumentError('Módulo de plantilla inválido.');
    }
    final now = DateFormatter.nowIsoUtc();
    final key =
        'CUSTOM_${_uuid.v4().replaceAll('-', '').substring(0, 12).toUpperCase()}';
    return _db.into(_db.messageTemplates).insert(
          MessageTemplatesCompanion.insert(
            templateKey: key,
            title: cleanTitle,
            body: cleanBody,
            targetModule: Value(targetModule),
            isActive: Value(isActive),
            updatedAt: now,
          ),
        );
  }

  Future<void> updateMessageTemplate({
    required int id,
    required String title,
    required String body,
    required String targetModule,
    required bool isActive,
  }) async {
    final cleanTitle = title.trim();
    final cleanBody = body.trim();
    if (cleanTitle.isEmpty) {
      throw ArgumentError('El título de la plantilla es obligatorio.');
    }
    if (cleanBody.isEmpty) {
      throw ArgumentError('El cuerpo del mensaje es obligatorio.');
    }
    if (!TemplateModule.all.contains(targetModule)) {
      throw ArgumentError('Módulo de plantilla inválido.');
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.messageTemplates)..where((t) => t.id.equals(id)))
        .write(
      MessageTemplatesCompanion(
        title: Value(cleanTitle),
        body: Value(cleanBody),
        targetModule: Value(targetModule),
        isActive: Value(isActive),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> deleteMessageTemplate(int id) async {
    final target = await (_db.select(
      _db.messageTemplates,
    )..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (target == null) return;
    if (MessageTemplateKey.isBuiltIn(target.templateKey)) {
      throw StateError(
        'Las plantillas base no se pueden eliminar; puedes desactivarlas o cambiar su módulo.',
      );
    }
    await (_db.delete(_db.messageTemplates)..where((t) => t.id.equals(id)))
        .go();
  }

  // ======================== PAPELERA (TRASH) ========================

  Future<TrashSnapshot> getTrashSnapshot() async {
    final categories = await (_db.select(_db.categories)
          ..where((t) => t.isDeleted.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();
    final banks = await (_db.select(_db.bankAccounts)
          ..where((t) => t.isDeleted.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();
    final customers = await (_db.select(_db.customers)
          ..where((t) => t.isDeleted.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();
    final purchases = await (_db.select(_db.purchases)
          ..where((t) => t.isDeleted.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();
    final products = await (_db.select(_db.products)
          ..where((t) => t.isDeleted.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();

    return TrashSnapshot(
      categories: categories,
      bankAccounts: banks,
      customers: customers,
      purchases: purchases,
      products: products,
    );
  }

  Future<void> restoreCategory(int id) async {
    final target = await (_db.select(
      _db.categories,
    )..where((t) => t.id.equals(id)))
        .getSingle();
    final active = await (_db.select(
      _db.categories,
    )..where((t) => t.isDeleted.equals(false)))
        .get();
    final conflict = active.any(
      (c) => c.name.trim().toLowerCase() == target.name.trim().toLowerCase(),
    );
    if (conflict) {
      throw StateError(
        'Ya existe una categoría activa llamada "${target.name}".',
      );
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(
        isDeleted: const Value(false),
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restoreBankAccount(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
      BankAccountsCompanion(
        isDeleted: const Value(false),
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restoreCustomer(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.customers)..where((t) => t.id.equals(id))).write(
      CustomersCompanion(
        isDeleted: const Value(false),
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restorePurchase(int id) async {
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.purchases)..where((t) => t.id.equals(id))).write(
      PurchasesCompanion(
        status: const Value(PurchaseStatus.habilitada),
        isDeleted: const Value(false),
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restoreProduct(int id) async {
    final prod = await (_db.select(
      _db.products,
    )..where((t) => t.id.equals(id)))
        .getSingle();
    final parentPurchase = await (_db.select(
      _db.purchases,
    )..where((t) => t.id.equals(prod.purchaseId)))
        .getSingleOrNull();
    if (parentPurchase == null || parentPurchase.isDeleted) {
      throw StateError(
        'Restaura primero la compra "${parentPurchase?.name ?? '#${prod.purchaseId}'}" antes de restaurar este producto.',
      );
    }
    final now = DateFormatter.nowIsoUtc();
    await (_db.update(_db.products)..where((t) => t.id.equals(id))).write(
      ProductsCompanion(
        isDeleted: const Value(false),
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
