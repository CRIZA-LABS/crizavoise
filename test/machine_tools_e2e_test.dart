// End to end with a realistic machine tools shop (test/fixtures/machine_tools_shop.dart), entered through the app's
// own services, then checked: stock, documents, payments, returns, reports, GST returns, every PDF template,
// barcode and quick-code lookup, search, and backup + restore.
//
//   flutter test test/machine_tools_e2e_test.dart
//   BASE_DB=<a CrizaVoise .db> OUT_DB=<path>   build on a copy of an existing company (keeps its users and
//                                               settings, replaces the business data) and save the result there
//   BULK=3000                                   also add a 3,000-item catalogue (search and report speed)
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/backup/backup_manager.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/invoice_service.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_report_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/services/backend_services.dart';
import 'package:crizavoise/services/gst/gst_returns.dart';
import 'package:crizavoise/services/pdf/pdf_service.dart';

import 'package:crizavoise/services/pdf/pdf_font_service.dart';

import 'fixtures/machine_tools_shop.dart';
import 'test_pdf_font_service.dart';

const _businessTables = [
  'invoice_items', 'invoice_payments', 'refunds', 'customer_credits', 'invoices', 'invoice_number_log',
  'purchase_bill_items', 'supplier_payments', 'purchase_bills', 'suppliers', 'stock_transactions',
  'product_photos', 'product_metadata', 'products', 'customers', 'company_info',
];

/// A big but believable catalogue: brands x tool types x sizes, with the right HSN and GST.
List<Product> bulkCatalogue(int count) {
  const brands = ['Bosch', 'Makita', 'Stanley', 'Taparia', 'Dewalt', 'Black+Decker', 'Ingco', 'Eastman', 'Jhalani', 'Pye', 'Kpt', 'Hitachi'];
  const kinds = [
    ('HSS Drill Bit', '8207', 18, 'pcs', ['3 mm', '4 mm', '5 mm', '6 mm', '8 mm', '10 mm', '12 mm', '13 mm']),
    ('Masonry Drill Bit', '8207', 18, 'pcs', ['6 mm', '8 mm', '10 mm', '12 mm', '16 mm']),
    ('Combination Spanner', '8204', 18, 'pcs', ['8 mm', '10 mm', '12 mm', '13 mm', '14 mm', '17 mm', '19 mm', '22 mm']),
    ('Ring Spanner', '8204', 18, 'pcs', ['6x7', '8x9', '10x11', '12x13', '14x15', '17x19']),
    ('Socket', '8204', 18, 'pcs', ['10 mm', '12 mm', '13 mm', '14 mm', '17 mm', '19 mm']),
    ('Screwdriver', '8205', 18, 'pcs', ['PH1 100 mm', 'PH2 150 mm', 'Flat 5 mm', 'Flat 6 mm', 'Flat 8 mm']),
    ('Cutting Wheel', '6804', 18, 'pcs', ['4 inch', '5 inch', '7 inch', '14 inch']),
    ('Grinding Wheel', '6804', 18, 'pcs', ['4 inch', '5 inch', '6 inch', '7 inch']),
    ('Hex Bolt MS', '7318', 18, 'kg', ['M6x25', 'M8x40', 'M10x50', 'M12x60', 'M16x80']),
    ('Allen Key Set', '8204', 18, 'set', ['9 pcs', '10 pcs']),
    ('Measuring Tape', '9017', 18, 'pcs', ['3 m', '5 m', '7.5 m', '10 m']),
    ('Safety Gloves', '6116', 5, 'pair', ['Cotton', 'Leather', 'Nitrile']),
  ];
  final out = <Product>[];
  var i = 0;
  outer:
  for (final b in brands) {
    for (final (kind, hsn, gst, unit, sizes) in kinds) {
      for (final size in sizes) {
        for (final variant in ['', ' (pack of 5)', ' Pro', ' Heavy Duty', ' (pack of 10)']) {
          if (out.length >= count) break outer;
          final base = 40 + (i * 37) % 1900;
          out.add(Product(
            id: 'bulk-$i',
            name: '$b $kind $size$variant',
            description: '',
            price: base.toDouble(),
            purchasePrice: (base * 0.76).roundToDouble(),
            stock: (i * 7) % 60,
            hsncode: hsn,
            tax_rate: gst,
            unit: unit,
            barcode: ean13('8907${i.toString().padLeft(8, '0')}'),
          ));
          i++;
        }
      }
    }
  }
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  late SeedFacts facts;
  final bulk = int.tryParse(Platform.environment['BULK'] ?? '') ?? 0;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    await initializeDateFormatting('en_US');
    tmp = Directory.systemTemp.createTempSync('cv_shop');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (call) async => tmp.path);
    SharedPreferences.setMockInitialValues({});
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
    );
    final base = Platform.environment['BASE_DB'];
    if (base != null) await File(base).copy(p.join(tmp.path, 'invoice_manager.db'));
    await DatabaseHelper().switchToFile('invoice_manager.db');
    final db = await DatabaseHelper().database;
    for (final t in _businessTables) {
      try {
        await db.delete(t);
      } catch (_) {} // a table this version does not have
    }
    facts = await seedMachineToolsShop();
    if (bulk > 0) await ProductService.insertBatch(bulkCatalogue(bulk));
  });

  tearDownAll(() async {
    final out = Platform.environment['OUT_DB'];
    if (out != null) {
      await (await DatabaseHelper().database).execute('VACUUM INTO ?', [out]);
    }
    await DatabaseHelper().close();
    try {
      tmp.deleteSync(recursive: true);
    } catch (_) {}
  });

  test('stock = opening + bought - sold + returned, for every product', () async {
    for (final id in facts.opening.keys) {
      final prod = (await ProductService.getProductById(id))!;
      if (prod.unlimitedStock) continue;
      final expected = facts.opening[id]! + (facts.bought[id] ?? 0) - (facts.sold[id] ?? 0) + (facts.returned[id] ?? 0);
      expect(prod.stock, expected.round(), reason: prod.name);
    }
  });

  test('documents: invoices, quotation, draft and credit note saved with their numbers', () async {
    final db = await DatabaseHelper().database;
    Future<int> count(String type, {bool draft = false}) async =>
        (await db.rawQuery('SELECT COUNT(*) c FROM invoices WHERE type = ? AND is_draft = ?', [type, draft ? 1 : 0])).first['c'] as int;
    expect(await count('Invoice'), facts.invoices.length);
    expect(await count('Quotation'), 1);
    expect(await count('Invoice', draft: true), 1);
    expect(await count('Credit Note'), 1);
    final numbers = (await db.rawQuery("SELECT invoice_number n FROM invoices WHERE type = 'Invoice' AND is_draft = 0")).map((r) => r['n']).toSet();
    expect(numbers.length, facts.invoices.length, reason: 'every invoice number is unique');
  });

  test('payments and the return: collected matches, the credit note lowers what Patel Fabrication owes', () async {
    final reports = SqliteReportRepository();
    final kpi = await reports.getRevenueSummary(DateTime(2026, 10, 1), DateTime(2026, 12, 1));
    expect(kpi.collected, closeTo(facts.paid, 0.01));
    expect(kpi.invoiceCount, facts.invoices.length);
    final owed = await reports.getOutstandingByCustomer();
    final pfInvoice = facts.invoices.lastWhere((i) => i.customer.id == 'pf');
    final saved = (await InvoiceService.getInvoiceById(pfInvoice.id))!;
    final glovesCredit = 5 * 45 * 1.05;
    expect(saved.outstandingBalance, closeTo(saved.total - glovesCredit, 0.01));
    expect(owed['pf'], closeTo(saved.outstandingBalance, 0.01));
  });

  test('reports run on the data and agree with it', () async {
    final r = SqliteReportRepository();
    final from = DateTime(2026, 10, 1), to = DateTime(2026, 12, 1);
    final top = await r.getTopProducts(from, to);
    expect(top, isNotEmpty);
    expect((await r.getTopCustomers(from, to)).first.name, isNotEmpty);
    expect(await r.getTaxByRate(from, to), isNotEmpty);
    expect((await r.getMonthlyRevenueTrend(from, to)).length, greaterThanOrEqualTo(2));
    expect(await r.getAgedReceivables(), isNotEmpty);
    final inv = await r.getInventoryValuationSummary();
    expect(inv.stockValue, greaterThan(0));
    expect((await r.getQuotationStats(from, to)), isNotNull);
  });

  test('GST returns: totals match the invoices; out-of-state sales are IGST', () async {
    final invoices = await SqliteInvoiceRepository().getInvoicesForExport(fromDate: DateTime(2026, 10, 1), toDate: DateTime(2026, 12, 1));
    final g = GstReturns.build(invoices: invoices, from: DateTime(2026, 11, 1), to: DateTime(2026, 12, 1), companyGstin: shopGstin);
    final nov = facts.invoices.where((i) => i.date.month == 11).toList();
    final taxable = nov.fold(0.0, (s, i) => s + i.subtotal) - 5 * 45; // credit note: 5 pairs of gloves
    expect(g.taxable, closeTo(taxable, 0.01));
    expect(g.igst, greaterThan(0));
    expect(g.b2b.map((b) => b.gstin).toSet(), containsAll(['24AAKFS4521K1Z3', '27AAECM9012P1Z4', '08AAHFR3344L1Z9']));
    expect(g.notes.single.type, 'Credit Note');
    expect(g.warnings, isEmpty, reason: 'shop GSTIN set, HSN codes everywhere, no inter-state B2C');
  });

  test('every PDF template renders a real invoice from this shop', () async {
    PdfFontService.debugUseTheme(TestPdfFontService.loadTheme());
    final invoice = (await InvoiceService.getInvoiceById(facts.invoices.firstWhere((i) => i.isInterState).id))!;
    for (final t in InvoiceTemplate.values) {
      final size = switch (t) {
        InvoiceTemplate.compact => PageSize.a6,
        InvoiceTemplate.thermal => PageSize.thermal80,
        _ => PageSize.a4,
      };
      await BackendServices.settings.setInvoiceTemplate(t);
      await BackendServices.settings.setPageSize(size);
      final pdf = await PDFService.generateInvoicePDF(invoice);
      final bytes = await pdf.save();
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-', reason: t.name);
    }
  });

  test('barcode scan, quick code and search find the right products', () async {
    expect((await ProductQuickCode.exactMatch(ean13('890123456001')))?.id, 'drill');
    expect((await ProductQuickCode.exactMatch('ts8'))?.id, 'spanner');
    final grinders = await ProductService.getProductsPaginated(offset: 0, limit: 20, query: 'grinder');
    expect(grinders.map((x) => x.id), containsAll(['grinder-b', 'grinder-m']));
    if (bulk > 0) {
      final sw = Stopwatch()..start();
      final hits = await ProductService.getProductsPaginated(offset: 0, limit: 50, query: 'spanner 13');
      final found = await ProductQuickCode.exactMatch(ean13('890700000042'));
      final total = (await (await DatabaseHelper().database).rawQuery('SELECT COUNT(*) c FROM products')).first['c'];
      // ignore: avoid_print
      print('search in $total products: ${sw.elapsedMilliseconds} ms (${hits.length} hits)');
      expect(found?.id, 'bulk-42');
      expect(sw.elapsedMilliseconds, lessThan(1500));
    }
  });

  test('backup and restore keep everything', () async {
    final db = await DatabaseHelper().database;
    Future<List<int>> counts() async => [
          for (final t in ['products', 'customers', 'invoices', 'purchase_bills', 'suppliers'])
            (await (await DatabaseHelper().database).rawQuery('SELECT COUNT(*) c FROM $t')).first['c'] as int,
        ];
    final before = await counts();
    final backup = await BackupManager().createBackup(companyId: 'default', companyName: 'CRIZA');
    expect(backup.success, isTrue, reason: backup.message);
    await db.delete('suppliers');
    expect((await counts())[4], 0);
    final restored = await BackupManager().restoreBackup(backupPath: backup.filePath!);
    expect(restored.success, isTrue, reason: restored.message);
    expect(await counts(), before);
  });
}
