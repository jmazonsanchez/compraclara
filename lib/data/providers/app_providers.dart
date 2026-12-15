import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/services/backup_service.dart';
import '../../core/services/local_notification_service.dart';
import '../../core/services/media_storage_service.dart';
import '../../core/services/security_service.dart';
import '../../core/services/telegram_service.dart';
import '../../core/services/whatsapp_service.dart';
import '../../domain/models/inventory_models.dart';
import '../../domain/models/sales_models.dart';
import '../../presentation/theme/app_theme.dart';
import '../database/app_database.dart';
import '../repositories/admin_repository.dart';
import '../repositories/inventory_repository.dart';
import '../repositories/sales_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final mediaStorageProvider = Provider<MediaStorageService>((ref) {
  return MediaStorageService();
});

final securityServiceProvider = Provider<SecurityService>((ref) {
  return SecurityService();
});

final localNotificationServiceProvider = Provider<LocalNotificationService>((ref) {
  return LocalNotificationService();
});

final whatsappServiceProvider = Provider<WhatsAppNotificationService>((ref) {
  return AssistedWhatsAppService();
});

final telegramServiceProvider = Provider<TelegramService>((ref) {
  return TelegramService();
});

final telegramSettingsProvider = FutureProvider<TelegramSettings>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(telegramServiceProvider).loadSettings();
});

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.watch(appDatabaseProvider));
});

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  return InventoryRepository(ref.watch(appDatabaseProvider));
});

final salesRepositoryProvider = Provider<SalesRepository>((ref) {
  return SalesRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(inventoryRepositoryProvider),
    ref.watch(localNotificationServiceProvider),
  );
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(
    ref.watch(appDatabaseProvider),
    ref.watch(mediaStorageProvider),
    security: ref.watch(securityServiceProvider),
  );
});

/// Gatillo global para recargar vistas de compras, inventario, ventas y dashboard.
class DataRevisionNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

final dataRevisionProvider = NotifierProvider<DataRevisionNotifier, int>(
  DataRevisionNotifier.new,
);

/// Stream reactivo de la configuración del negocio.
final businessConfigStreamProvider = StreamProvider<BusinessConfigRow?>((ref) {
  return ref.watch(adminRepositoryProvider).watchConfig();
});

final activeCategoriesProvider = StreamProvider<List<CategoryRow>>((ref) {
  return ref.watch(adminRepositoryProvider).watchActiveCategories();
});

final activeBankAccountsProvider = StreamProvider<List<BankAccountRow>>((ref) {
  return ref.watch(adminRepositoryProvider).watchActiveBankAccounts();
});

final activeCustomersProvider = StreamProvider<List<CustomerRow>>((ref) {
  return ref.watch(adminRepositoryProvider).watchActiveCustomers();
});

final messageTemplatesProvider =
    StreamProvider<List<MessageTemplateRow>>((ref) {
  return ref.watch(adminRepositoryProvider).watchMessageTemplates();
});

final trashSnapshotProvider = FutureProvider<TrashSnapshot>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(adminRepositoryProvider).getTrashSnapshot();
});

final purchaseSummariesProvider = FutureProvider<List<PurchaseSummary>>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(inventoryRepositoryProvider).getPurchaseSummaries();
});

final purchaseProductsProvider =
    FutureProvider.family<List<ProductWithStock>, int>((ref, purchaseId) {
  ref.watch(dataRevisionProvider);
  return ref
      .watch(inventoryRepositoryProvider)
      .getProductsWithStock(purchaseId: purchaseId);
});

final availableEnabledProductsProvider =
    FutureProvider<List<ProductWithStock>>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(inventoryRepositoryProvider).getProductsWithStock(
        onlyAvailable: true,
        onlyEnabledPurchases: true,
      );
});

final allSalesDetailsProvider = FutureProvider<List<SaleWithDetails>>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(salesRepositoryProvider).getSalesWithDetails();
});

final backupDueProvider = FutureProvider<bool>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(backupServiceProvider).isBackupDue();
});

class NavIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setIndex(int index) => state = index;
}

final navIndexProvider = NotifierProvider<NavIndexNotifier, int>(
  NavIndexNotifier.new,
);

class AppLockNotifier extends Notifier<bool> {
  bool _initialized = false;

  @override
  bool build() => false;

  void initializeIfNeeded({required bool securityEnabled}) {
    if (_initialized) return;
    _initialized = true;
    state = securityEnabled;
  }

  void lock() => state = true;
  void unlock() => state = false;
}

final appLockProvider = NotifierProvider<AppLockNotifier, bool>(
  AppLockNotifier.new,
);

class PrivacyModeNotifier extends Notifier<bool> {
  @override
  bool build() {
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    return config?.privacyHideAmounts ?? false;
  }

  Future<void> toggle() async {
    final next = !state;
    state = next;
    await ref.read(adminRepositoryProvider).updatePrivacyHideAmounts(next);
  }

  Future<void> setHidden(bool hidden) async {
    state = hidden;
    await ref.read(adminRepositoryProvider).updatePrivacyHideAmounts(hidden);
  }
}

final privacyHideAmountsProvider =
    NotifierProvider<PrivacyModeNotifier, bool>(PrivacyModeNotifier.new);

final activeThemeStateProvider = Provider<({
  ThemeMode mode,
  AppPastelPalette palette,
})>((ref) {
  final config = ref.watch(businessConfigStreamProvider).asData?.value;
  return (
    mode: AppTheme.parseThemeMode(config?.themeMode),
    palette: AppPastelPalette.fromId(config?.themePaletteId),
  );
});

class AppBootstrapState {
  const AppBootstrapState({
    required this.tableCounts,
    required this.config,
  });

  final Map<String, int> tableCounts;
  final BusinessConfigRow? config;
}

final appBootstrapProvider = FutureProvider<AppBootstrapState>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final media = ref.watch(mediaStorageProvider);
  final security = ref.watch(securityServiceProvider);
  final notifications = ref.watch(localNotificationServiceProvider);

  await media.ensureDirectories();
  await notifications.initialize();
  final counts = await db.getTableCounts();
  final config = await ref.read(adminRepositoryProvider).getConfig();

  final hasPin = await security.hasPinConfigured();
  final shouldLock = (config?.securityEnabled ?? false) && hasPin;
  ref.read(appLockProvider.notifier).initializeIfNeeded(
        securityEnabled: shouldLock,
      );

  return AppBootstrapState(tableCounts: counts, config: config);
});
