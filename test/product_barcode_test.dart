// Product barcodes: saved with the product, found by search (exact barcode first), looked up exactly when a
// scanner presses Enter, unique per product, and added to existing databases by the v63 migration.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/models/product.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_barcode');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var n = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('barcode_${n++}.db');
    for (final p in [
      Product(id: 'a', name: 'Bosch Drill GSB 500', description: '', price: 2999, stock: 4, hsncode: '8467', tax_rate: 18, barcode: '8901234567897'),
      Product(id: 'b', name: 'Drill bit 8901', description: '', price: 99, stock: 40, hsncode: '8207', tax_rate: 18, quickCode: 'DB8'),
      Product(id: 'c', name: 'Cutting disc', description: '', price: 45, stock: 90, hsncode: '6804', tax_rate: 18, barcode: 'CD-4IN'),
    ]) {
      await ProductService.insertProduct(p);
    }
  });

  test('barcode is saved and read back', () async {
    final r = await ProductService.getProductsPaginated(offset: 0, limit: 10, query: 'Bosch');
    expect(r.single.barcode, '8901234567897');
  });

  test('exact barcode is found first in the billing search', () async {
    final r = await ProductService.getProductsPaginated(offset: 0, limit: 10, query: '8901234567897');
    expect(r.first.id, 'a');
  });

  test('exactMatch: barcode or quick code, nothing for a partial code', () async {
    expect((await ProductQuickCode.exactMatch(' 8901234567897 '))?.id, 'a');
    expect((await ProductQuickCode.exactMatch('db8'))?.id, 'b'); // quick codes ignore case
    expect((await ProductQuickCode.exactMatch('cd-4in')), isNull); // barcodes are exact
    expect((await ProductQuickCode.exactMatch('8901')), isNull);
    expect((await ProductQuickCode.exactMatch('')), isNull);
  });

  test('a barcode belongs to one product', () async {
    expect(await ProductQuickCode.barcodeTaken('8901234567897'), isTrue);
    expect(await ProductQuickCode.barcodeTaken('8901234567897', excludeProductId: 'a'), isFalse);
    expect(await ProductQuickCode.barcodeTaken('0000000000000'), isFalse);
  });

  test('the v63 migration adds the barcode column to an older database', () async {
    final db = await openDatabase(inMemoryDatabasePath);
    await DatabaseHelper().createDbForTest(db, 62);
    await db.execute('DROP INDEX idx_products_barcode'); // a v62 database had neither
    await db.execute('ALTER TABLE products DROP COLUMN barcode');
    expect((await db.rawQuery('PRAGMA table_info(products)')).any((c) => c['name'] == 'barcode'), isFalse);
    await DatabaseHelper().upgradeDbForTest(db, 62, 63);
    expect((await db.rawQuery('PRAGMA table_info(products)')).any((c) => c['name'] == 'barcode'), isTrue);
    await db.close();
  });
}
