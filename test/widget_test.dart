import 'dart:typed_data';

import 'package:compraclara/core/constants/app_constants.dart';
import 'package:compraclara/core/services/media_storage_service.dart';
import 'package:compraclara/core/utils/currency_formatter.dart';
import 'package:compraclara/core/utils/date_formatter.dart';
import 'package:compraclara/core/utils/money_math.dart';
import 'package:compraclara/data/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:uuid/uuid.dart';

void main() {
  group('Utilidades base (moneda, fechas y matemáticas exactas)', () {
    test('CurrencyFormatter formatea USD y respeta Modo Privacidad', () {
      expect(CurrencyFormatter.formatCents(0), r'$0.00');
      expect(CurrencyFormatter.formatCents(1250), r'$12.50');
      expect(CurrencyFormatter.formatCents(125450), r'$1,254.50');
      expect(CurrencyFormatter.formatCents(-350), r'-$3.50');
      expect(
        CurrencyFormatter.formatCents(125450, hideAmount: true),
        r'$••••',
      );
      expect(CurrencyFormatter.parseToCents('19,99'), 1999);
      expect(CurrencyFormatter.parseToCents(r'$12.50'), 1250);
    });

    test('DateFormatter genera nomenclatura oficial de compra', () {
      final date = DateTime(2026, 12, 11);
      expect(DateFormatter.formatDate(date), '11-12-2026');
      expect(
        DateFormatter.buildPurchaseName(
          sequenceNumber: 1,
          categoryName: 'Blusas',
          date: date,
        ),
        'COMPRA 1 - BLUSAS [11-12-2026]',
      );
    });

    test('MoneyMath prorratea descuentos multi-compra sin perder centavos', () {
      // 3 líneas iguales de $10.00 con descuento global de $1.00 (100 centavos)
      final prorated = MoneyMath.prorateDiscountCents(
        lineBaseSubtotalsCents: const [1000, 1000, 1000],
        orderDiscountCents: 100,
      );
      expect(prorated.fold<int>(0, (a, b) => a + b), 100);
      expect(prorated, [34, 33, 33]);
    });

    test('MediaStorageService comprime y redimensiona imágenes grandes', () {
      final bigImage = img.Image(width: 2400, height: 1600);
      img.fill(bigImage, color: img.ColorRgb8(216, 123, 148));
      final rawPng = Uint8List.fromList(img.encodePng(bigImage));

      final compressed = MediaStorageService.compressImageBytes(rawPng);
      final decoded = img.decodeImage(compressed);
      expect(decoded, isNotNull);
      expect(decoded!.width, lessThanOrEqualTo(AppConstants.maxImageDimensionPx));
      expect(
        decoded.height,
        lessThanOrEqualTo(AppConstants.maxImageDimensionPx),
      );
    });
  });

  group('Base de datos SQLite (drift) - 11 tablas, FKs y limpieza de producción',
      () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    test('Inicia limpia sin data de prueba y con semilla mínima de producción',
        () async {
      final counts = await db.getTableCounts();
      expect(counts['business_config'], 1);
      expect(counts['categories'], 6);
      expect(counts['message_templates'], 4);
      // Cero datos demo por defecto (regla estricta para build móvil)
      expect(counts['purchases'], 0);
      expect(counts['products'], 0);
      expect(counts['customers'], 0);
      expect(counts['sales'], 0);
    });

    test('Enforce PRAGMA foreign_keys = ON y rechaza FKs inválidas', () async {
      final now = DateFormatter.nowIsoUtc();
      expect(
        () => db.into(db.purchases).insert(
              PurchasesCompanion.insert(
                uuid: const Uuid().v4(),
                sequenceNumber: 1,
                categoryId: 9999, // FK inexistente
                name: 'COMPRA 1 - INVALIDA',
                purchaseDate: now,
                createdAt: now,
                updatedAt: now,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    });
  });
}
