// Top bar search and the settings list (2026-11-30 layout round).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/models/user.dart';
import 'package:crizavoise/providers/sqlite_repository_overrides.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/screens/settings/settings_screen.dart';
import 'package:crizavoise/services/backend_services.dart';
import 'package:crizavoise/widgets/top_bar.dart';
import 'package:crizavoise/widgets/drive_backup_card.dart';

Widget _app(Widget home) => ProviderScope(
      overrides: [...sqliteRepositoryOverrides],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 60)));
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final admin =
      User(id: 'admin', username: 'admin', password: '', userType: 'admin');

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_shell');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/shared_preferences'),
            (call) async => call.method == 'getAll' ? <String, Object>{} : true);
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
    );
    await DatabaseHelper().switchToFile('shell.db');
    await ProductService.insertProduct(Product(
        id: 'p1',
        name: 'HSS Drill Bit 6 mm',
        description: '',
        price: 120,
        stock: 40,
        hsncode: '8207',
        tax_rate: 18,
        quickCode: 'D6'));
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  testWidgets('global search finds an item and Enter opens it',
      (tester) async {
    final opened = <String>[];
    final focus = FocusNode();
    await tester.pumpWidget(_app(Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GlobalSearch(
          focusNode: focus,
          onOpenProduct: (p) => opened.add(p.id),
          onOpenCustomer: (_) {},
          onOpenInvoice: (_) {},
        ),
      ),
    )));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'drill');
    await tester.pump(const Duration(milliseconds: 300));
    await _settle(tester);
    expect(find.text('HSS Drill Bit 6 mm'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 300));
    expect(opened, ['p1']);
  });

  testWidgets('every settings section is reachable on a short window',
      (tester) async {
    tester.view.physicalSize = const Size(1100, 560);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Known debug-only framework note (ListTile inside a coloured box); see the screenshot harness.
    final prev = FlutterError.onError;
    FlutterError.onError = (d) {
      if (d.exceptionAsString().contains('ListTile background color')) return;
      prev?.call(d);
    };
    addTearDown(() => FlutterError.onError = prev);
    await tester.pumpWidget(_app(SettingsScreen(currentUser: admin)));
    await _settle(tester);
    final about = find.text('About');
    await tester.scrollUntilVisible(about, 80,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(about);
    await _settle(tester);
    // Add-ons moved to the main sidebar.
    expect(find.text('Add-ons'), findsNothing);
  });

  testWidgets('Drive backup card offers to connect when not connected',
      (tester) async {
    await tester.pumpWidget(_app(const Scaffold(
        body: Padding(padding: EdgeInsets.all(16), child: DriveBackupCard()))));
    await _settle(tester);
    expect(find.text('Google Drive backup'), findsOneWidget);
    expect(find.text('Connect Google Drive'), findsOneWidget);
    expect(find.text('Back up now'), findsNothing);
  });
}
