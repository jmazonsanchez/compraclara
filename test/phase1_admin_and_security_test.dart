import 'package:compraclara/core/services/security_service.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:compraclara/data/repositories/admin_repository.dart';
import 'package:compraclara/presentation/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Fase 1 - SecurityService (PIN, Recuperación local y Hash seguro)', () {
    late SecurityService security;

    setUp(() {
      security = SecurityService(store: MemorySecureKeyStore());
    });

    test('Configura PIN, verifica correcto/incorrecto y recupera por pregunta y código',
        () async {
      final code = await security.setupPin(
        pin: '2580',
        recoveryAnswer: 'Quito',
      );
      expect(code, matches(RegExp(r'^\d{4}-\d{4}$')));
      expect(await security.hasPinConfigured(), isTrue);
      expect(await security.verifyPin('2580'), isTrue);
      expect(await security.verifyPin('1111'), isFalse);

      // Recuperación insensible a mayúsculas/espacios
      expect(await security.verifyRecoveryAnswer('  quito  '), isTrue);
      expect(await security.verifyRecoveryAnswer('Guayaquil'), isFalse);
      expect(await security.verifyRecoveryCode(code), isTrue);
      expect(
        await security.verifyRecoveryCode(code.replaceAll('-', '')),
        isTrue,
      );

      await security.updatePinOnly('994411');
      expect(await security.verifyPin('2580'), isFalse);
      expect(await security.verifyPin('994411'), isTrue);

      await security.clearSecurity();
      expect(await security.hasPinConfigured(), isFalse);
    });
  });

  group('Fase 1 - 8 Temas Pastel y AdminRepository (CRUD + Papelera)', () {
    late AppDatabase db;
    late AdminRepository repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repo = AdminRepository(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('Los 8 temas pastel (4 claros + 4 oscuros) se construyen sin errores',
        () {
      expect(AppPastelPalette.values.length, 4);
      for (final palette in AppPastelPalette.values) {
        final light = AppTheme.buildTheme(
          palette,
          brightness: Brightness.light,
        );
        final dark = AppTheme.buildTheme(
          palette,
          brightness: Brightness.dark,
        );
        expect(light.brightness, Brightness.light);
        expect(dark.brightness, Brightness.dark);
      }
    });

    test('Onboarding único persiste datos de negocio, Ecuador (+593) y tema',
        () async {
      var cfg = await repo.getConfig();
      expect(cfg!.onboardingCompleted, isFalse);

      await repo.completeOnboarding(
        companyName: 'Moda Clara EC',
        countryName: 'Ecuador',
        phoneCountryCode: '+593',
        phoneNumber: '0998877665',
        address: 'Guayaquil',
        socialLinks: '@modaclara.ec',
        themeMode: 'dark',
        themePaletteId: AppPastelPalette.pastelLavender.id,
      );

      cfg = await repo.getConfig();
      expect(cfg!.onboardingCompleted, isTrue);
      expect(cfg.companyName, 'Moda Clara EC');
      expect(cfg.phoneCountryCode, '+593');
      expect(cfg.themeMode, 'dark');
      expect(cfg.themePaletteId, 'pastel_lavender');
    });

    test('Categorías, Bancos, Clientes y restauración desde Papelera',
        () async {
      // Categorías: previene duplicados activos y soporta borrado/restauración
      final catId = await repo.createCategory('Perfumes');
      await expectLater(
        () => repo.createCategory('perfumes'),
        throwsStateError,
      );
      await repo.softDeleteCategory(catId);
      var trash = await repo.getTrashSnapshot();
      expect(trash.categories.any((c) => c.id == catId), isTrue);
      await repo.restoreCategory(catId);
      trash = await repo.getTrashSnapshot();
      expect(trash.categories.any((c) => c.id == catId), isFalse);

      // Cuentas bancarias: mantiene una sola cuenta principal
      final b1 = await repo.saveBankAccount(
        bankName: 'Banco Pichincha',
        accountType: 'Ahorros',
        accountNumber: '2200112233',
        holderName: 'Ana Pérez',
        isPrimary: true,
      );
      final b2 = await repo.saveBankAccount(
        bankName: 'Banco Guayaquil',
        accountType: 'Corriente',
        accountNumber: '0044556677',
        holderName: 'Ana Pérez',
        isPrimary: true,
      );
      final banks = await repo.watchActiveBankAccounts().first;
      expect(banks.firstWhere((b) => b.id == b1).isPrimary, isFalse);
      expect(banks.firstWhere((b) => b.id == b2).isPrimary, isTrue);

      // Clientes: nombre obligatorio, email opcional, soft delete y restore
      final cId = await repo.saveCustomer(
        name: 'Camila Torres',
        phoneCountryCode: '+593',
        phoneNumber: '0981122334',
        email: 'camila@example.com',
      );
      await repo.softDeleteCustomer(cId);
      trash = await repo.getTrashSnapshot();
      expect(trash.customers.any((c) => c.id == cId), isTrue);
      await repo.restoreCustomer(cId);
      final activeCustomers = await repo.watchActiveCustomers().first;
      expect(activeCustomers.any((c) => c.id == cId), isTrue);
    });
  });
}
