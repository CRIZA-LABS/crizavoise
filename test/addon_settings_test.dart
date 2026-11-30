// Add-on keys belong to the installation: switching or replacing a company
// database must never lose them (owner report 2026-11-30).
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/services/backend_services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final host = AddonHost.instance;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_addon_settings');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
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

  test('old per-company key is copied once, then survives a database swap',
      () async {
    await DatabaseHelper().switchToFile('shop_a.db');
    await BackendServices.settings
        .setSetting(SettingKey.addonKeys, '{"*":"CVA1.old"}');
    await BackendServices.settings
        .setSetting(SettingKey.addonsAutoStart, '{"whatsapp-link":true}');

    expect(await host.sharedKey(), 'CVA1.old');
    expect(await host.autoStart('whatsapp-link'), isTrue);
    expect(File('${tmp.path}/addons/settings.json').existsSync(), isTrue);

    // A fresh company database (like the test-shop swap) has no key.
    await DatabaseHelper().switchToFile('shop_b.db');
    expect(await host.sharedKey(), 'CVA1.old');
    expect(await host.licenseKey('whatsapp-link'), 'CVA1.old');
    expect(await host.autoStart('whatsapp-link'), isTrue);
  });

  test('a saved key wins over the old company setting', () async {
    await host.setSharedKey(' CVA1.new ');
    await DatabaseHelper().switchToFile('shop_a.db'); // still has CVA1.old
    expect(await host.sharedKey(), 'CVA1.new');
    await host.setAutoStart('whatsapp-link', false);
    expect(await host.autoStart('whatsapp-link'), isFalse);
  });
}
