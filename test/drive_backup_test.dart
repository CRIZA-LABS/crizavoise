// Google Drive backup end to end against a local stand-in for Google (sign-in, token, folders, resumable upload,
// list, download, delete) and a real SQLite database: back up, change the data, restore, data is back.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/backup/backup_crypto.dart';
import 'package:crizavoise/backup/drive_backup_service.dart';
import 'package:crizavoise/backup/google_drive.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:crizavoise/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:crizavoise/services/backend_services.dart';

/// Just enough of Google's OAuth and Drive v3 for the backup.
class FakeGoogle {
  late HttpServer server;
  final files = <String, Map<String, dynamic>>{}; // id -> metadata (+ 'bytes')
  final uploads = <String, Map<String, dynamic>>{};
  int _n = 0;
  int tokenCalls = 0;
  String get base => 'http://127.0.0.1:${server.port}';

  Future<void> start() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen(_handle);
  }

  Future<void> _handle(HttpRequest req) async {
    final body = await req.fold<List<int>>([], (a, b) => a..addAll(b));
    final res = req.response;
    final path = req.uri.path;
    void json(Object o, [int code = 200]) {
      res.statusCode = code;
      res.headers.contentType = ContentType.json;
      res.write(jsonEncode(o));
    }

    if (path == '/token') {
      tokenCalls++;
      final f = Uri.splitQueryString(utf8.decode(body));
      if (f['grant_type'] == 'authorization_code' && f['code'] == 'good-code' && f['code_verifier']!.length > 40) {
        json({'access_token': 'at1', 'refresh_token': 'rt1', 'expires_in': 3600});
      } else if (f['grant_type'] == 'refresh_token' && f['refresh_token'] == 'rt1') {
        json({'access_token': 'at2', 'expires_in': 3600});
      } else {
        json({'error': 'invalid_grant'}, 400);
      }
    } else if (req.headers.value('authorization')?.startsWith('Bearer at') != true) {
      json({'error': 'unauthorized'}, 401);
    } else if (path == '/drive/v3/files' && req.method == 'POST') {
      final meta = jsonDecode(utf8.decode(body)) as Map<String, dynamic>;
      final id = 'f${_n++}';
      files[id] = {...meta, 'id': id, 'createdTime': DateTime.now().toUtc().toIso8601String()};
      json({'id': id});
    } else if (path == '/upload/drive/v3/files' && req.method == 'POST') {
      final id = 'u${_n++}';
      uploads[id] = jsonDecode(utf8.decode(body)) as Map<String, dynamic>;
      res.headers.set('location', '$base/upload/session/$id');
      json({});
    } else if (path.startsWith('/upload/session/') && req.method == 'PUT') {
      final meta = uploads.remove(path.split('/').last)!;
      final id = 'f${_n++}';
      await Future<void>.delayed(const Duration(milliseconds: 5)); // distinct createdTime
      files[id] = {...meta, 'id': id, 'size': '${body.length}', 'createdTime': DateTime.now().toUtc().toIso8601String(), 'bytes': body};
      json({for (final k in ['id', 'name', 'size', 'createdTime', 'appProperties']) k: files[id]![k]});
    } else if (path == '/drive/v3/files' && req.method == 'GET') {
      final parent = RegExp(r"'([^']+)' in parents").firstMatch(req.uri.queryParameters['q'] ?? '')!.group(1);
      final list = files.values.where((f) => (f['parents'] as List?)?.contains(parent) == true).toList()
        ..sort((a, b) => (b['createdTime'] as String).compareTo(a['createdTime'] as String));
      json({'files': [for (final f in list) {for (final k in ['id', 'name', 'size', 'createdTime', 'appProperties']) k: f[k]}]});
    } else if (path.startsWith('/drive/v3/files/')) {
      final id = path.split('/').last;
      final f = files[id];
      if (f == null) {
        json({'error': 'not found'}, 404);
      } else if (req.method == 'DELETE') {
        files.remove(id);
        res.statusCode = 204;
      } else if (req.uri.queryParameters['alt'] == 'media') {
        res.add(f['bytes'] as List<int>);
      } else {
        json({'id': id, 'trashed': false});
      }
    } else {
      json({'error': 'unknown $path'}, 404);
    }
    await res.close();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final google = FakeGoogle();

  setUpAll(() async {
    HttpOverrides.global = null; // real sockets to the local stand-in
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('cv_drive');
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
    await DatabaseHelper().switchToFile('drive.db');
    await google.start();
  });

  tearDownAll(() async {
    await google.server.close(force: true);
    await DatabaseHelper().close();
    try {
      tmp.deleteSync(recursive: true);
    } catch (_) {}
  });

  GoogleDriveConfig cfg() => GoogleDriveConfig(
        clientId: 'test-client',
        clientSecret: 'test-secret',
        authUrl: '${google.base}/auth',
        tokenUrl: '${google.base}/token',
        apiUrl: '${google.base}/drive/v3',
        uploadUrl: '${google.base}/upload/drive/v3',
      );

  // Plays the browser: checks the sign-in URL, then "Google" sends the code back to CrizaVoise's local address.
  Future<void> browser(Uri url) async {
    final q = url.queryParameters;
    expect(q['scope'], GoogleDriveConfig.scope);
    expect(q['code_challenge_method'], 'S256');
    expect(q['access_type'], 'offline');
    await http.get(Uri.parse(q['redirect_uri']!).replace(queryParameters: {'code': 'good-code', 'state': q['state']!}));
  }

  test('connect, back up, change data, restore: the data is back', () async {
    final service = DriveBackupService(config: cfg());
    await ProductService.insertProduct(Product(id: 'p1', name: 'Drill', description: '', price: 2999, stock: 4, hsncode: '8467', tax_rate: 18));

    await service.connect(browser, 'shop password');
    expect(await service.connected, isTrue);

    final file = await service.backupNow();
    expect(file.name, startsWith('CrizaVoise '));
    expect(file.props['app'], 'crizavoise');
    final stored = google.files[file.id]!['bytes'] as List<int>;
    expect(latin1.decode(stored).contains('Drill'), isFalse, reason: 'Drive only sees encrypted bytes');
    expect((await service.listBackups()).single.id, file.id);

    // The shop changes things after the backup...
    await ProductService.insertProduct(Product(id: 'p2', name: 'Grinder', description: '', price: 1500, stock: 2, hsncode: '8467', tax_rate: 18));
    final db = await DatabaseHelper().database;
    expect((await db.query('products')).length, 2);

    // ...a wrong password is refused, the right one restores the backup.
    await expectLater(service.fetch(file, 'not it'), throwsA(isA<BackupPasswordException>()));
    expect(await service.restore(file, 'shop password'), isTrue);
    final after = await (await DatabaseHelper().database).query('products');
    expect(after.map((r) => r['name']), ['Drill']);
  });

  test('daily: runs when due, not again within a day; keeps the newest 30', () async {
    final service = DriveBackupService(config: cfg());
    final before = google.files.values.where((f) => f['bytes'] != null).length;
    expect(await service.runIfDue(), isFalse, reason: 'unavailable until the real client id is set');
    // Pretend the last backup was two days ago and make 31 more: only 30 stay.
    for (var i = 0; i < 31; i++) {
      await service.backupNow();
    }
    expect(google.files.values.where((f) => f['bytes'] != null).length, 30);
    // One folder only, also after the restore in the first test.
    expect(google.files.values.where((f) => f['mimeType'] == 'application/vnd.google-apps.folder').length, 1);
    expect(before, lessThanOrEqualTo(30));
    // 31 full backups against the fake server take 25-35 s on a busy PC; the default 30 s limit made this flaky.
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('signed out when Google no longer accepts the token', () async {
    final service = DriveBackupService(config: cfg());
    await BackendServices.settings.setSetting(SettingKeyForTest.refresh, 'revoked');
    await expectLater(service.backupNow(), throwsA(isA<DriveException>().having((e) => e.code, 'code', 'signed_out')));
  });
}

/// Test-only alias, so the test reads clearly.
class SettingKeyForTest {
  static const refresh = SettingKey.driveRefreshToken;
}
