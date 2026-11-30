// Renders real CrizaVoise screens (temp SQLite DB, real fonts and icons) in
// light and dark and writes PNGs to build/screenshots/. Used for design
// review because Windows Smart App Control can block the unsigned app.
//
// Run:  SCREENSHOTS=1 flutter test test/screenshots/app_screenshots_test.dart
// (skipped in normal `flutter test` runs).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/common/constants.dart';
import 'package:crizavoise/screens/customer_management_screen_v2.dart';
import 'package:crizavoise/screens/create_invoice_screen_v2.dart';
import 'package:crizavoise/widgets/keyboard_nav.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/user.dart';
import 'package:crizavoise/providers/sqlite_repository_overrides.dart';
import 'package:crizavoise/providers/theme_provider.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/screens/auth/create_account_screen.dart';
import 'package:crizavoise/screens/auth/forgot_password_screen.dart';
import 'package:crizavoise/screens/auth/login_screen.dart';
import 'package:crizavoise/screens/auth/recovery_code_screen.dart';
import 'package:crizavoise/screens/settings/addons_screen.dart';
import 'package:crizavoise/screens/reports/gst_returns_view.dart';
import 'package:crizavoise/widgets/product_form.dart';
import 'package:crizavoise/screens/settings/license_screen.dart';
import 'package:crizavoise/screens/dashboard_screen.dart';
import 'package:crizavoise/services/backend_services.dart';
import 'package:crizavoise/theme/app_theme.dart';
import 'package:crizavoise/utils/session_manager.dart';

import 'seed.dart';

final _enabled = Platform.environment.containsKey('SCREENSHOTS');
final _out = Directory('build/screenshots');

// Render as the real target platform (Windows desktop density/scrollbars).
final _windows = TargetPlatformVariant.only(TargetPlatform.windows);

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      final bytes = File(f).readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? r'C:\flutter';
  await family('Inter', ['assets/fonts/Inter-Variable.ttf']);
  await family('BricolageGrotesque', ['assets/fonts/BricolageGrotesque-Variable.ttf']);
  await family('NotoSansDevanagari', ['assets/fonts/NotoSansDevanagari-Regular.ttf']);
  await family('MaterialIcons',
      ['$flutterRoot/bin/cache/artifacts/material_fonts/materialicons-regular.otf']);
  // Roboto is the fallback for widgets that don't set a family.
  await family('Roboto', ['$flutterRoot/bin/cache/artifacts/material_fonts/roboto-regular.ttf']);
}

Future<void> _shot(WidgetTester tester, String name) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const Key('shot')));
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    _out.createSync(recursive: true);
    File('${_out.path}/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

/// An open dialog on its own (the 'shot' boundary sits below the navigator).
Future<void> _shotDialog(WidgetTester tester, String name) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.ancestor(of: find.byType(Dialog), matching: find.byType(RepaintBoundary)).first);
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    _out.createSync(recursive: true);
    File('${_out.path}/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

/// Known debug-only framework assertion on desktop (ListTile ink inside a
/// coloured box) — rendering is unaffected; tracked in CLAUDE.md.
void _ignoreKnownAsserts() {
  final prev = FlutterError.onError;
  FlutterError.onError = (d) {
    if (d.exceptionAsString().contains('ListTile background color')) return;
    prev?.call(d);
  };
  addTearDown(() => FlutterError.onError = prev);
}

/// SHOTS_SIZE=1024x600 renders at another window size (small laptops).
Size get _defaultSize {
  final v = Platform.environment['SHOTS_SIZE']?.split('x');
  if (v == null || v.length != 2) return const Size(1366, 820);
  return Size(double.parse(v[0]), double.parse(v[1]));
}

Future<void> _pumpApp(WidgetTester tester, Widget home, ThemeMode mode,
    {Size? size}) async {
  size ??= _defaultSize;
  _ignoreKnownAsserts();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...sqliteRepositoryOverrides,
      themeModeProvider.overrideWith((ref) => mode),
    ],
    child: RepaintBoundary(
      key: const Key('shot'),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: mode,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  ));
  // Let async loads (DB queries) complete, then settle animations.
  for (var i = 0; i < 24; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
    await tester.pump(const Duration(milliseconds: 300));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    if (!_enabled) return;
    HttpOverrides.global = null; // the add-ons screen loads the real store catalog
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_shots');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/shared_preferences'),
            (call) async => call.method == 'getAll' ? <String, Object>{} : true);
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
    );
    await _loadFonts();
    // SHOTS_DB=<a CrizaVoise .db> renders that data (e.g. the machine tools test shop) instead of the demo store.
    final shotsDb = Platform.environment['SHOTS_DB'];
    if (shotsDb != null) await File(shotsDb).copy('${tmp.path}${Platform.pathSeparator}shots.db');
    await DatabaseHelper().switchToFile('shots.db');
    if (shotsDb == null) await seedDemoData();
  });

  tearDownAll(() async {
    if (!_enabled) return;
    await DatabaseHelper().close();
    try { tmp.deleteSync(recursive: true); } catch (_) {}
  });

  final admin = User(id: 'admin', username: 'admin', password: '', userType: 'admin');

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    final m = mode == ThemeMode.light ? 'light' : 'dark';

    testWidgets('login · $m', (tester) async {
      await _pumpApp(tester, const LoginScreen(), mode);
      await _shot(tester, 'login_$m');
    }, skip: !_enabled, variant: _windows);

    final authScreens = <String, Widget Function()>{
      'create_account': () => CreateAccountScreen(defaultAdmin: admin),
      'recovery_code': () => RecoveryCodeScreen(
          code: 'K7QM-2XPA-9DWE-4HTC', username: 'owner', onDone: () {}, onLater: () {}),
      'forgot_password': () => const ForgotPasswordScreen(),
      'license': () => const LicenseScreen(),
      'addons': () => const AddonsScreen(),
      'gst_returns': () => const Scaffold(body: GstReturnsView()),
      // The New product form as its dialog shows it (480 px wide, scrolling).
      'product_form': () => Scaffold(
            body: Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: SizedBox(width: 480, height: 760, child: SingleChildScrollView(child: ProductForm(user: admin))),
                ),
              ),
            ),
          ),
    };
    for (final e in authScreens.entries) {
      testWidgets('${e.key} · $m', (tester) async {
        await _pumpApp(tester, e.value(), mode);
        if (e.key == 'addons') {
          // The store catalog comes over the network: wait for it, up to ~15 s.
          for (var i = 0; i < 50 && find.byType(CircularProgressIndicator).evaluate().isNotEmpty; i++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
            await tester.pump(const Duration(milliseconds: 100));
          }
        }
        await _shot(tester, '${e.key}_$m');
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(minutes: 1)); // let request time-outs run out
      }, skip: !_enabled, variant: _windows);
    }

    // New Invoice with the product search list open (typed "a").
    testWidgets('new_invoice_search · $m', (tester) async {
      await _pumpApp(tester, Scaffold(body: CreateInvoiceScreenV2(user: admin)), mode);
      await tester.tap(find.ancestor(of: find.byIcon(Icons.search), matching: find.byType(TextField)).first);
      await tester.pump();
      await tester.enterText(find.ancestor(of: find.byIcon(Icons.search), matching: find.byType(TextField)).first, 'a');
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }
      await _shot(tester, 'new_invoice_search_$m');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    }, skip: !_enabled, variant: _windows);

    // Keyboard checks: a list with its highlight, a picked bill line, the keys list.
    testWidgets('keys_check · $m', (tester) async {
      await _pumpApp(tester, Scaffold(body: CustomerManagementScreenV2(user: admin)), mode);
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 300));
      await _shot(tester, 'customers_keys_$m');
      KeyHints.visible.value = true;
      await tester.pump(const Duration(milliseconds: 200));
      await _shot(tester, 'customers_hints_$m');
      KeyHints.visible.value = false;
      await tester.pumpWidget(const SizedBox());

      await _pumpApp(tester, Scaffold(body: CreateInvoiceScreenV2(user: admin)), mode);
      final search = find.ancestor(of: find.byIcon(Icons.search), matching: find.byType(TextField)).first;
      for (final q in ['rice', 'sugar']) {
        await tester.tap(search);
        await tester.enterText(search, q);
        for (var i = 0; i < 6; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
          await tester.pump(const Duration(milliseconds: 200));
        }
        await tester.testTextInput.receiveAction(TextInputAction.done);
        for (var i = 0; i < 6; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
          await tester.pump(const Duration(milliseconds: 200));
        }
        // A quantity prompt may open: accept it.
        final ok = find.widgetWithText(ElevatedButton, 'Add');
        if (ok.evaluate().isNotEmpty) {
          await tester.tap(ok.first);
          for (var i = 0; i < 6; i++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
            await tester.pump(const Duration(milliseconds: 200));
          }
        }
      }
      // Down from the (empty) search box goes to the lines, Down again picks the next one.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 300));
      await _shot(tester, 'invoice_line_keys_$m');
      KeyHints.visible.value = true;
      await tester.pump(const Duration(milliseconds: 200));
      await _shot(tester, 'invoice_hints_$m');
      KeyHints.visible.value = false;

      final ctx = tester.element(find.byType(CreateInvoiceScreenV2));
      showKeyboardKeysDialog(ctx, bindings: [
        for (final k in ['H', 'N', 'B', 'I', 'Q', 'C', 'P', 'U', 'L', 'R', 'S', 'A', 'K'])
          KeyNavBinding(LogicalKeyboardKey(k.codeUnitAt(0) + 32), 'Go to $k', () {}),
      ], ctrlShortcuts: AppShortcuts.all(ctx));
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await _shotDialog(tester, 'keys_dialog_$m');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    }, skip: !_enabled, variant: _windows);

    testWidgets('all screens · $m', (tester) async {
      await _pumpApp(tester, DashboardScreen(admin), mode);
      const pages = {
        'New Invoice': 'new_invoice',
        'Invoices': 'invoices',
        'Customers': 'customers',
        'Products': 'products',
        'Reports': 'reports',
        'Settings': 'settings',
      };
      // A collapsed sidebar (narrow window) shows icons with tooltips only.
      // Sidebar items are found by tooltip first: screens have their own "More" buttons.
      Finder navItem(String label) => find.byTooltip(label).evaluate().isNotEmpty
          ? find.byTooltip(label).first
          : find.text(label).first;
      bool shown(String label) =>
          find.text(label).evaluate().isNotEmpty || find.byTooltip(label).evaluate().isNotEmpty;
      for (final e in pages.entries) {
        if (!shown(e.key)) {
          await tester.tap(navItem('More'), warnIfMissed: false);
          await tester.pump(const Duration(milliseconds: 400));
        }
        final nav = navItem(e.key);
        await tester.tap(nav, warnIfMissed: false);
        // Wait until the screen has loaded (no spinner), up to ~14 s: a big test shop takes longer than the demo.
        for (var i = 0; i < 40 && (i < 12 || find.byType(CircularProgressIndicator).evaluate().isNotEmpty); i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
          await tester.pump(const Duration(milliseconds: 250));
        }
        await _shot(tester, '${e.value}_$m');
      }
      SessionManager.dispose();
      await tester.pumpWidget(const SizedBox());
    }, skip: !_enabled, variant: _windows);

    testWidgets('dashboard · $m', (tester) async {
      await _pumpApp(tester, DashboardScreen(admin), mode);
      await _shot(tester, 'dashboard_$m');
      // Same screen with key hints switched on (K).
      KeyHints.visible.value = true;
      await tester.pump();
      await _shot(tester, 'dashboard_keys_$m');
      KeyHints.visible.value = false;
      SessionManager.dispose();
      await tester.pumpWidget(const SizedBox());
    }, skip: !_enabled, variant: _windows);
  }
}
