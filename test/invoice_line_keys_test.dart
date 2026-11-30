// New bill, keyboard only: Up/Down picks a line, numpad + changes its
// quantity, Enter puts the cursor in its quantity box (type, Enter keeps it),
// Delete removes it, Ctrl+D saves the draft. Same ffi sqflite harness as invoice_save_stock_check_test.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:crizavoise/database/customer_service.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/invoice_service.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/customer.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/models/invoice_item.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/providers/sqlite_repository_overrides.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/services/backend_services.dart';
import 'package:crizavoise/screens/create_invoice_screen_v2.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('crizavoise_line_keys_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('line_keys_test.db');
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
    );
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Product product(String id, String name) => Product(
        id: id,
        name: name,
        description: '',
        price: 100,
        stock: 50,
        hsncode: '',
        tax_rate: 0,
      );
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '', gstin: '');

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> waitFor(WidgetTester tester, Finder finder) async {
    for (var i = 0; i < 100 && finder.evaluate().isEmpty; i++) {
      await settle(tester);
    }
  }

  // The quantity boxes in line order.
  List<String> quantities(WidgetTester tester) => tester
      .widgetList<TextField>(find.byWidgetPredicate((w) =>
          w is TextField && w.textAlign == TextAlign.center && w.controller != null))
      .map((t) => t.controller!.text)
      .toList();

  testWidgets('bill lines: pick, +, type quantity, delete', (tester) async {
    final a = product('pA', 'Product A'), b = product('pB', 'Product B');
    final draft = (await tester.runAsync(() async {
      await ProductService.insertProduct(a);
      await ProductService.insertProduct(b);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: '00000001',
        customer: customer,
        items: [InvoiceItem(product: a, quantity: 2), InvoiceItem(product: b, quantity: 1)],
        date: DateTime(2026, 1, 1),
        type: 'Invoice',
        isDraft: true,
      ));
      return InvoiceService.getInvoiceById('00000001');
    }))!;

    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: CreateInvoiceScreenV2(invoiceToEdit: draft)),
      ),
    ));
    await settle(tester);
    await waitFor(tester, find.text('Product B'));
    expect(quantities(tester), ['2', '1']);

    // Click the first line (picks it, bill gets the keys), then + adds one.
    await tester.tap(find.text('Product A'));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.numpadAdd);
    await tester.pump();
    expect(quantities(tester), ['3', '1']);

    // Next line, Enter → type 5 → Enter keeps it.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.byWidgetPredicate((w) => w is EditableText && w.focusNode.hasFocus), '5');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(quantities(tester), ['3', '5']);

    // Typing in the quantity box never changes other lines or navigates.
    expect(find.text('Product A'), findsOneWidget);

    // Delete removes the picked line.
    await tester.sendKeyEvent(LogicalKeyboardKey.delete);
    await tester.pump();
    expect(find.text('Product B'), findsNothing);
    expect(quantities(tester), ['3']);

    // Ctrl+D saves the draft with the changes made by keyboard.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyD);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    Invoice? saved;
    for (var i = 0; i < 100; i++) {
      await settle(tester);
      saved = await tester.runAsync<Invoice?>(() => InvoiceService.getInvoiceById('00000001'));
      if (saved != null && saved.items.length == 1) break;
    }
    expect(saved!.isDraft, isTrue);
    expect(saved.items.map((i) => (i.product.id, i.quantity)).toList(), [('pA', 3.0)]);
  });

  testWidgets('fast billing: after adding an item the cursor is back in the product search', (tester) async {
    final c = product('pC', 'Product C');
    final draft = (await tester.runAsync(() async {
      await ProductService.insertProduct(c);
      await InvoiceService.insertInvoice(Invoice(
        id: '00000002',
        customer: customer,
        items: [InvoiceItem(product: c, quantity: 1)],
        date: DateTime(2026, 1, 2),
        type: 'Invoice',
        isDraft: true,
      ));
      return InvoiceService.getInvoiceById('00000002');
    }))!;
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: CreateInvoiceScreenV2(invoiceToEdit: draft)),
      ),
    ));
    await settle(tester);
    final search = find.ancestor(of: find.byIcon(Icons.search), matching: find.byType(TextField)).first;
    bool searchFocused() => tester
        .widget<EditableText>(find.descendant(of: search, matching: find.byType(EditableText)))
        .focusNode
        .hasFocus;

    await tester.tap(search);
    await tester.enterText(search, 'Product C');
    await settle(tester);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await waitFor(tester, find.widgetWithText(ElevatedButton, 'Add'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add').first);
    await settle(tester);
    expect(quantities(tester).length, greaterThanOrEqualTo(1));
    expect(searchFocused(), isTrue, reason: 'back in search for the next item');
    await tester.pump(const Duration(seconds: 1)); // let the search box's close delay run out
  });
}
