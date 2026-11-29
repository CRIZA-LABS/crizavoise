// The add-on store: signed catalog, SHA-256 checked downloads, install / update / remove, add-on keys.
// A local HTTP server plays the store, with a test key pair instead of Criza Labs' key.
// LIVE_STORE=1 also checks the real catalog on GitHub against the key built into the app.
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' as hash;
import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/addons/addon_store.dart';

List<int> zipOf(Map<String, String> files) {
  final a = Archive();
  files.forEach((name, text) => a.addFile(ArchiveFile.bytes(name, utf8.encode(text))));
  return ZipEncoder().encode(a);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory support;
  late HttpServer server;
  late SimpleKeyPair keys;
  late List<int> publicKey;
  final served = <String, List<int>>{};
  String base = '';

  setUpAll(() async {
    // flutter_test answers every HTTP request with 400; this test talks to its own local server.
    HttpOverrides.global = null;
    support = Directory.systemTemp.createTempSync('cv_store');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (call) async => support.path);
    keys = await Ed25519().newKeyPair();
    publicKey = (await keys.extractPublicKey()).bytes;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    base = 'http://127.0.0.1:${server.port}';
    server.listen((req) {
      final body = served[req.uri.path];
      req.response.statusCode = body == null ? 404 : 200;
      if (body != null) req.response.add(body);
      req.response.close();
    });
  });

  tearDownAll(() async {
    await server.close(force: true);
    support.deleteSync(recursive: true);
  });

  Map<String, Object?> fileEntry(String path, List<int> bytes) {
    served[path] = bytes;
    return {'url': '$base$path', 'sha256': hash.sha256.convert(bytes).toString(), 'size': bytes.length};
  }

  /// Publishes a signed catalog with the runtime and one add-on version; returns the store.
  Future<AddonStore> publish(String version, {List<int>? addonZip, bool tamperCatalog = false}) async {
    final runtime = zipOf({'runtime.json': '{"id":"node","version":"1.0.0"}', 'node.exe': 'fake'});
    final addon = addonZip ??
        zipOf({
          'addon.json': jsonEncode({'id': 'demo', 'name': 'Demo', 'version': version, 'protocol': 1, 'entry': ['@node', 'app/src/server.js']}),
          'app/src/server.js': '// v$version',
        });
    final catalog = utf8.encode(jsonEncode({
      'format': 1,
      'runtime': {'node': {'version': '1.0.0', 'files': {AddonStore.platform: fileEntry('/runtime.zip', runtime)}}},
      'addons': [
        {'id': 'demo', 'name': 'Demo', 'version': version, 'description': 'd', 'price': '', 'files': {AddonStore.platform: fileEntry('/demo-$version.zip', addon)}},
      ],
    }));
    final sig = await Ed25519().sign(catalog, keyPair: keys);
    served['/catalog.json'] = tamperCatalog ? [...catalog, 32] : catalog;
    served['/catalog.json.sig'] = utf8.encode(base64Encode(sig.bytes));
    return AddonStore(catalogUrl: '$base/catalog.json', publicKey: publicKey);
  }

  Future<Directory> addons() => AddonHost.addonsFolder();

  test('versions compare by number', () {
    expect(compareVersions('1.2.10', '1.2.9'), 1);
    expect(compareVersions('1.0', '1.0.0'), 0);
    expect(compareVersions('0.9.1', '1.0.0'), -1);
  });

  test('install, then update keeps the add-on data, then remove', () async {
    var store = await publish('1.0.0');
    var c = await store.fetchCatalog();
    expect(c.addons.single.version, '1.0.0');
    await store.install(c, c.addons.single);
    final root = await addons();
    expect(File(p.join(root.path, '_runtime', 'node', 'node.exe')).existsSync(), isTrue);
    expect(File(p.join(root.path, 'demo', 'app', 'src', 'server.js')).readAsStringSync(), '// v1.0.0');
    expect((await AddonHost.instance.installed()).map((m) => m.id), ['demo']); // _runtime is not listed

    File(p.join(root.path, 'demo', 'data', 'session.txt'))
      ..createSync(recursive: true)
      ..writeAsStringSync('linked');
    store = await publish('1.1.0');
    c = await store.fetchCatalog();
    await store.install(c, c.addons.single);
    expect(File(p.join(root.path, 'demo', 'app', 'src', 'server.js')).readAsStringSync(), '// v1.1.0');
    expect(File(p.join(root.path, 'demo', 'data', 'session.txt')).readAsStringSync(), 'linked');
    expect(root.listSync().map((e) => p.basename(e.path)).where((n) => n.startsWith('.')), isEmpty);

    await store.uninstall('demo');
    expect(Directory(p.join(root.path, 'demo')).existsSync(), isFalse);
  });

  test('a changed catalog is refused', () async {
    final store = await publish('1.0.0', tamperCatalog: true);
    await expectLater(store.fetchCatalog(), throwsA(isA<StoreException>().having((e) => e.code, 'code', 'bad_signature')));
  });

  test('a download that does not match the catalog is refused and nothing is installed', () async {
    final store = await publish('2.0.0');
    final c = await store.fetchCatalog();
    served['/demo-2.0.0.zip'] = zipOf({'addon.json': '{"id":"demo"}', 'evil.js': 'x'});
    await expectLater(store.install(c, c.addons.single), throwsA(isA<StoreException>().having((e) => e.code, 'code', 'bad_download')));
    expect(Directory(p.join((await addons()).path, 'demo')).existsSync(), isFalse);
  });

  test('a zip that writes outside its folder is refused', () async {
    final store = await publish('3.0.0', addonZip: zipOf({'../../outside.txt': 'x', 'addon.json': '{}'}));
    final c = await store.fetchCatalog();
    await expectLater(store.install(c, c.addons.single), throwsA(isA<StoreException>()));
    expect(File(p.join(support.parent.path, 'outside.txt')).existsSync(), isFalse);
  });

  test('add-on keys: one, several, all, expired, forged', () async {
    Future<String> key(Object a, {String? expires, SimpleKeyPair? by}) async {
      final payload = utf8.encode(jsonEncode({'a': a, 'n': 'Shop', 'i': '2026-11-30', 'e': expires}));
      final sig = await Ed25519().sign(payload, keyPair: by ?? keys);
      return 'CVA1.${base64Url.encode(payload).replaceAll('=', '')}.${base64Url.encode(sig.bytes).replaceAll('=', '')}';
    }

    final one = await AddonKeyInfo.check(await key('whatsapp-link'), publicKey: publicKey);
    expect([one.valid, one.covers('whatsapp-link'), one.covers('barcode-labels')], [true, true, false]);
    final two = await AddonKeyInfo.check(await key(['whatsapp-link', 'barcode-labels']), publicKey: publicKey);
    expect(two.covers('barcode-labels'), isTrue);
    final all = await AddonKeyInfo.check(await key('*'), publicKey: publicKey);
    expect(all.covers('anything-new'), isTrue);
    final old = await AddonKeyInfo.check(await key('*', expires: '2020-01-01'), publicKey: publicKey);
    expect([old.valid, old.reason], [false, 'expired']);
    final forged = await AddonKeyInfo.check(await key('*', by: await Ed25519().newKeyPair()), publicKey: publicKey);
    expect([forged.valid, forged.reason], [false, 'signature']);
    expect((await AddonKeyInfo.check('hello')).reason, 'format');

    // Locked to computers: works on a listed one, not elsewhere.
    Future<String> locked(List<String> codes) async {
      final payload = utf8.encode(jsonEncode({'a': '*', 'n': 'Shop', 'i': '2026-11-30', 'e': null, 'd': codes}));
      final sig = await Ed25519().sign(payload, keyPair: keys);
      return 'CVA1.${base64Url.encode(payload).replaceAll('=', '')}.${base64Url.encode(sig.bytes).replaceAll('=', '')}';
    }
    final lockedKey = await locked(['AR7JW-YCMED', 'ZZZZZ-ZZZZZ']);
    expect((await AddonKeyInfo.check(lockedKey, publicKey: publicKey, thisDevice: 'AR7JW-YCMED')).valid, isTrue);
    final elsewhere = await AddonKeyInfo.check(lockedKey, publicKey: publicKey, thisDevice: 'AAAAA-BBBBB');
    expect([elsewhere.valid, elsewhere.reason], [false, 'other_device']);
  });

  test('the real store catalog is signed by Criza Labs', () async {
    final c = await AddonStore().fetchCatalog();
    expect(c.addons.map((a) => a.id), containsAll(['whatsapp-link', 'barcode-labels']));
    expect(c.runtimeVersion, isNotEmpty);
  }, skip: Platform.environment['LIVE_STORE'] == null ? 'set LIVE_STORE=1 to check the real catalog' : false);

  // Real store, real download, real run: LIVE_INSTALL_KEY=<a CVA1 key covering barcode-labels>
  test('installs Barcode Labels from the real store and prints labels', () async {
    final store = AddonStore();
    final c = await store.fetchCatalog();
    await store.install(c, c.byId('barcode-labels')!);
    final m = (await AddonHost.instance.installed()).firstWhere((m) => m.id == 'barcode-labels');
    await AddonHost.instance.start(m, licenseKeyOverride: Platform.environment['LIVE_INSTALL_KEY']);
    expect((await AddonHost.instance.status(m.id)).state, 'ready');
    final r = await AddonHost.instance.runAction(m.id, 'print-labels', {
      'items': [
        {'name': 'Bosch Drill', 'price': 2999, 'barcode': '8901234567890'},
      ],
      'options': {'layout': 'roll-50x25'},
    });
    expect(String.fromCharCodes(r.pdf!.take(5)), '%PDF-');
    await AddonHost.instance.stop(m.id);
  }, skip: Platform.environment['LIVE_INSTALL_KEY'] == null ? 'set LIVE_INSTALL_KEY to install from the real store' : false,
      timeout: const Timeout(Duration(minutes: 5)));
}
