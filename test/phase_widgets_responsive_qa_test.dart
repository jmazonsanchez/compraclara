import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/backup_service.dart';
import 'package:compraclara/core/services/local_notification_service.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/services/security_service.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/providers/app_providers.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/data/repositories/inventory_repository.dart';
import 'package:compraclara/data/repositories/sales_repository.dart';
import 'package:compraclara/presentation/admin/admin_hub_screen.dart';
import 'package:compraclara/presentation/admin/backup_screen.dart';
import 'package:compraclara/presentation/admin/bank_accounts_screen.dart';
import 'package:compraclara/presentation/admin/categories_screen.dart';
import 'package:compraclara/presentation/admin/company_profile_screen.dart';
import 'package:compraclara/presentation/admin/customers_screen.dart';
import 'package:compraclara/presentation/admin/security_settings_screen.dart';
import 'package:compraclara/presentation/admin/theme_settings_screen.dart';
import 'package:compraclara/presentation/admin/trash_screen.dart';
import 'package:compraclara/presentation/admin/whatsapp_templates_screen.dart';
import 'package:compraclara/presentation/catalog/catalog_builder_screen.dart';
import 'package:compraclara/presentation/dashboard/dashboard_screen.dart';
import 'package:compraclara/presentation/home/home_screen.dart';
import 'package:compraclara/presentation/onboarding/onboarding_screen.dart';
import 'package:compraclara/presentation/purchases/purchases_screen.dart';
import 'package:compraclara/presentation/sales/sale_form_screen.dart';
import 'package:compraclara/presentation/sales/sales_screen.dart';
import 'package:compraclara/presentation/security/lock_screen.dart';
import 'package:compraclara/presentation/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MemMedia implements MediaStorageService {
  final Map<String, Uint8List> _m = {};
  @override
  Future<void> ensureDirectories() async {}
  @override
  Future<String> saveCompressedImage({
    required Uint8List rawBytes,
    required MediaFolder folder,
    String? customFileName,
  }) async =>
      saveBytes(
        bytes: rawBytes,
        folder: folder,
        fileName: customFileName ?? 'img.jpg',
      );
  @override
  Future<String> saveBytes({
    required Uint8List bytes,
    required MediaFolder folder,
    required String fileName,
  }) async {
    final p = '${folder.relativeDir}/$fileName';
    _m[p] = bytes;
    return p;
  }

  @override
  Future<Uint8List?> readBytes(String relativePath) async => _m[relativePath];
  @override
  Future<void> deleteFile(String relativePath) async => _m.remove(relativePath);
  @override
  Future<List<String>> listFiles(MediaFolder folder) async {
    final prefix = '${folder.relativeDir}/';
    return _m.keys.where((k) => k.startsWith(prefix)).toList()..sort();
  }
}

const _viewports = [
  Size(390, 844), // Móvil Vertical
  Size(844, 390), // Móvil Horizontal
  Size(768, 1024), // Tablet Vertical
  Size(1024, 768), // Tablet Horizontal
];

Future<void> _verifyScreenAcross4Viewports({
  required WidgetTester tester,
  required Widget child,
  required AppDatabase db,
  required MediaStorageService media,
  required SecurityService security,
  required void Function() verify,
}) async {
  final inv = InventoryRepository(db);
  final admin = AdminRepository(db);
  final sales = SalesRepository(db, inv, LocalNotificationService());
  final backup = BackupService(db, media);

  for (final size in _viewports) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          mediaStorageProvider.overrideWithValue(media),
          securityServiceProvider.overrideWithValue(security),
          adminRepositoryProvider.overrideWithValue(admin),
          inventoryRepositoryProvider.overrideWithValue(inv),
          salesRepositoryProvider.overrideWithValue(sales),
          backupServiceProvider.overrideWithValue(backup),
        ],
        child: MaterialApp(
          theme: AppTheme.buildTheme(
            AppPastelPalette.pastelRose,
            brightness: Brightness.light,
          ),
          home: MediaQuery(
            data: MediaQueryData(size: size),
            child: Scaffold(body: child),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 80));
    await tester.pump(const Duration(milliseconds: 80));
    expect(tester.takeException(), isNull);
    verify();
  }

  // Desmontar árbol y vaciar timer 0ms interno de Drift StreamQueryStore
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 20));
  tester.view.resetPhysicalSize();
}

void main() {
  late AppDatabase db;
  late _MemMedia media;
  late SecurityService security;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    media = _MemMedia();
    security = SecurityService(store: MemorySecureKeyStore());

    final admin = AdminRepository(db);
    await admin.completeOnboarding(
      companyName: 'Test Boutique EC',
      countryName: 'Ecuador',
      phoneCountryCode: '+593',
      phoneNumber: '0991234567',
      themeMode: 'light',
      themePaletteId: 'pastel_rose',
    );
    final inv = InventoryRepository(db);
    final cats = await admin.watchActiveCategories().first;
    final p1 = await inv.savePurchase(
      categoryId: cats.first.id,
      name: 'COMPRA 1 - ACCESORIOS [12-12-2026]',
      purchaseDate: DateTime(2026, 12, 12),
      allowsPartialPayments: true,
      additionalExpensesCents: 500,
    );
    await inv.saveProduct(
      purchaseId: p1,
      categoryId: cats.first.id,
      name: 'Collar Dorado',
      gender: ProductGender.mujer,
      initialQty: 5,
      costPriceCents: 600,
      salePriceCents: 1500,
    );
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets('Fase 1 QA Responsivo (4 viewports): Onboarding, Lock, Seguridad y todas las pantallas de Admin',
      (tester) async {
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const OnboardingScreen(initialStep: 0),
      db: db,
      media: media,
      security: security,
      verify: () {
        expect(find.textContaining('Bienvenido a Compra Clara'), findsOneWidget);
        expect(find.text('Comenzar'), findsOneWidget);
      },
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const OnboardingScreen(initialStep: 1),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Configura tu negocio'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const LockScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Ingresa tu PIN para continuar'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const AdminHubScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Perfil de la Empresa'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const CompanyProfileView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Perfil de la Empresa'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const ThemeSettingsView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('4 Temas Pastel · Modo Claro'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const SecuritySettingsView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Bloqueo de app con PIN'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const CategoriesView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Categorías'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const BankAccountsView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Cuentas Bancarias'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const CustomersView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Directorio de Clientes'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const WhatsAppTemplatesView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Plantillas y WhatsApp'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const TrashView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Papelera'), findsOneWidget),
    );
  });

  testWidgets('Fase 2 QA Responsivo (4 viewports): Compras y Catálogo PDF',
      (tester) async {
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const PurchasesScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.textContaining('COMPRA 1'), findsWidgets),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const CatalogBuilderScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Catálogo de Disponibles'), findsOneWidget),
    );
  });

  testWidgets('Fase 3 QA Responsivo (4 viewports): Ventas y Nueva Venta Multi-Compra',
      (tester) async {
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const SalesScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Venta'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const SaleFormScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Nueva Venta'), findsOneWidget),
    );
  });

  testWidgets('Fase 4 y 5 QA Responsivo (4 viewports): Inicio, Dashboard y Backup',
      (tester) async {
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const HomeScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.textContaining('Test Boutique EC'), findsWidgets),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const DashboardScreen(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Inversión Total'), findsOneWidget),
    );
    await _verifyScreenAcross4Viewports(
      tester: tester,
      child: const BackupView(),
      db: db,
      media: media,
      security: security,
      verify: () => expect(find.text('Exportar Backup .zip'), findsOneWidget),
    );
  });
}
