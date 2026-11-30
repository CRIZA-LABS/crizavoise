// Item info popup data (Ctrl+I): sold prices after discounts, only real
// saved invoices, last prices to one customer, and purchase costs.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/product_price_history_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_price_history');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('history.db');
    final db = await DatabaseHelper().database;

    Future<void> inv(String id, String date, String customer,
            {String type = 'Invoice',
            int draft = 0,
            String? deleted,
            String? status}) =>
        db.insert('invoices', {
          'id': id,
          'customer_id': customer,
          'customer_name': 'Cust $customer',
          'date': date,
          'type': type,
          'is_draft': draft,
          'deleted_at': deleted,
          'status': status,
          'invoice_number': 'INV-$id',
        });
    Future<void> line(String inv, double qty, double price,
            {double discount = 0, int percent = 0, int perUnit = 0}) =>
        db.insert('invoice_items', {
          'id': '$inv-line',
          'invoice_id': inv,
          'product_id': 'drill',
          'product_name': 'Drill 10mm',
          'product_price': price,
          'unit_price': price,
          'quantity': qty,
          'discount': discount,
          'discount_is_percent': percent,
          'discount_per_unit': perUnit,
        });

    await inv('1', '2026-10-01T10:00:00', 'A');
    await line('1', 2, 100); // 100
    await inv('2', '2026-10-05T10:00:00', 'B');
    await line('2', 4, 100, discount: 10, percent: 1); // 90
    await inv('3', '2026-10-09T10:00:00', 'A');
    await line('3', 5, 100, discount: 25); // whole-line 25 off -> 95
    await inv('4', '2026-10-12T10:00:00', 'A');
    await line('4', 1, 100, discount: 5, perUnit: 1); // 5 off each unit -> 95
    // Not counted: draft, trash, declined, quotation.
    await inv('5', '2026-10-20T10:00:00', 'A', draft: 1);
    await line('5', 1, 10);
    await inv('6', '2026-10-21T10:00:00', 'A', deleted: '2026-10-22');
    await line('6', 1, 10);
    await inv('7', '2026-10-23T10:00:00', 'A', status: 'declined');
    await line('7', 1, 10);
    await inv('8', '2026-10-24T10:00:00', 'A', type: 'Quotation');
    await line('8', 1, 10);

    await db.insert('purchase_bills', {
      'id': 'p1',
      'supplier_name': 'Tool Co',
      'bill_number': 'B-9',
      'bill_date': '2026-09-20',
      'is_draft': 0,
    });
    await db.insert('purchase_bill_items', {
      'id': 'p1-1',
      'bill_id': 'p1',
      'product_id': 'drill',
      'quantity': 50,
      'cost_per_unit': 62.5,
    });
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  test('sold prices after discounts, real invoices only', () async {
    final h = await ProductPriceHistoryService.load('drill');
    expect(h.saleCount, 4);
    expect(h.unitsSold, 12);
    expect(h.lowestSold, closeTo(90, 1e-9));
    expect(h.highestSold, closeTo(100, 1e-9));
    // (2*100 + 4*90 + 5*95 + 1*95) / 12
    expect(h.averageSold, closeTo(1130 / 12, 1e-9));
    expect(h.recentSales.first.number, 'INV-4');
    expect(h.recentSales.map((l) => l.unitPrice),
        everyElement(greaterThanOrEqualTo(90)));
  });

  test('last prices to one customer, newest first', () async {
    final h = await ProductPriceHistoryService.load('drill', customerId: 'A');
    expect(h.customerSales.map((l) => l.number), ['INV-4', 'INV-3', 'INV-1']);
    expect(h.customerSales.first.unitPrice, closeTo(95, 1e-9));
  });

  test('purchase cost from saved bills', () async {
    final h = await ProductPriceHistoryService.load('drill');
    expect(h.purchases.single.party, 'Tool Co');
    expect(h.purchases.single.unitPrice, 62.5);
  });

  test('unknown product gives an empty history', () async {
    final h = await ProductPriceHistoryService.load('nope');
    expect(h.saleCount, 0);
    expect(h.lowestSold, isNull);
    expect(h.recentSales, isEmpty);
  });
}
