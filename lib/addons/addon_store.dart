import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' as hash;
import 'package:cryptography/cryptography.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:path/path.dart' as p;

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/addons/device_code.dart';

/// Add-on public key (Ed25519, raw 32 bytes): signs the store catalog and add-on licence keys. The private key is
/// kept by Criza Labs (crizavoise-addons/.secrets); this is the same key as in the add-ons' shared/license.js.
const _addonPublicKeySpki = 'MCowBQYDK2VwAyEAnG2xVk8Xmj6lIdF4NKPmKMbgj8qNI195JKiZQTyqiqY=';
List<int> get addonPublicKey => base64Decode(_addonPublicKeySpki).sublist(12);

/// One downloadable file in the catalog.
class StoreFile {
  final String url, sha256;
  final int size;
  StoreFile(this.url, this.sha256, this.size);
  static StoreFile? fromJson(Object? j) => j is Map && j['url'] is String && j['sha256'] is String
      ? StoreFile(j['url'] as String, (j['sha256'] as String).toLowerCase(), (j['size'] as num?)?.toInt() ?? 0)
      : null;
}

/// An add-on offered in the store.
class StoreAddon {
  final String id, name, version, description, notice, price, runtime;
  final StoreFile? file; // for this computer's platform; null = not available here
  final int order; // place in the store list (lower first), same number as in the add-on's addon.json
  StoreAddon(this.id, this.name, this.version, this.description, this.notice, this.price, this.runtime, this.file,
      [this.order = 999]);
}

class StoreCatalog {
  final String runtimeVersion;
  final StoreFile? runtimeFile;
  final List<StoreAddon> addons;
  StoreCatalog(this.runtimeVersion, this.runtimeFile, this.addons);

  StoreAddon? byId(String id) {
    for (final a in addons) {
      if (a.id == id) return a;
    }
    return null;
  }
}

/// What a licence key says, checked here with the public key (the add-ons check it again themselves).
class AddonKeyInfo {
  final bool valid;
  final String? name, expires, reason;
  final List<String> addons; // ids, or ['*'] for every add-on
  final List<String> devices; // computer codes the key is locked to; empty = any computer
  const AddonKeyInfo(
      {required this.valid, this.name, this.expires, this.reason, this.addons = const [], this.devices = const []});

  bool covers(String id) => valid && (addons.contains('*') || addons.contains(id));
  bool get expired => expires != null && DateTime.now().toIso8601String().substring(0, 10).compareTo(expires!) > 0;

  /// [thisDevice] is for tests; the app uses this computer's code.
  static Future<AddonKeyInfo> check(String key, {List<int>? publicKey, String? thisDevice}) async {
    final parts = key.trim().split('.');
    if (parts.length != 3 || parts[0] != 'CVA1') return const AddonKeyInfo(valid: false, reason: 'format');
    try {
      final payload = base64Url.decode(base64Url.normalize(parts[1]));
      final sig = base64Url.decode(base64Url.normalize(parts[2]));
      final ok = await Ed25519().verify(payload,
          signature: Signature(sig, publicKey: SimplePublicKey(publicKey ?? addonPublicKey, type: KeyPairType.ed25519)));
      if (!ok) return const AddonKeyInfo(valid: false, reason: 'signature');
      final j = jsonDecode(utf8.decode(payload)) as Map<String, dynamic>;
      final a = j['a'];
      final ids = a is List ? a.map((e) => e.toString()).toList() : [a.toString()];
      final d = j['d'];
      final devices = d == null ? <String>[] : (d is List ? d : [d]).map((e) => normalizeDeviceCode(e.toString())).toList();
      final info = AddonKeyInfo(valid: true, name: j['n'] as String?, expires: j['e'] as String?, addons: ids, devices: devices);
      AddonKeyInfo bad(String reason) =>
          AddonKeyInfo(valid: false, reason: reason, name: info.name, expires: info.expires, addons: ids, devices: devices);
      if (info.expired) return bad('expired');
      if (devices.isNotEmpty) {
        final mine = thisDevice ?? await thisDeviceCode();
        if (mine == null || !devices.contains(mine)) return bad('other_device');
      }
      return info;
    } catch (_) {
      return const AddonKeyInfo(valid: false, reason: 'format');
    }
  }
}

/// Compares "1.2.10" with "1.2.9" numerically.
int compareVersions(String a, String b) {
  List<int> parse(String v) => v.split(RegExp(r'[.+-]')).take(3).map((s) => int.tryParse(s) ?? 0).toList();
  final x = parse(a), y = parse(b);
  for (var i = 0; i < 3; i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d.sign;
  }
  return 0;
}

class StoreException implements Exception {
  final String code; // offline, bad_signature, bad_download, not_available, install_failed
  StoreException(this.code);
  @override
  String toString() => 'StoreException($code)';
}

/// The add-on store: a catalog signed by Criza Labs, downloads checked by SHA-256, installed into the add-ons
/// folder next to a shared Node runtime (`_runtime/node`). Nothing is downloaded unless the person opens
/// Settings -> Add-ons or presses Install / Update.
class AddonStore {
  AddonStore({String? catalogUrl, http.Client? client, List<int>? publicKey})
      : catalogUrl = catalogUrl ?? defaultCatalogUrl,
        _client = client ?? IOClient(HttpClient()..connectionFactory = _connectAnyAddress),
        _publicKey = publicKey ?? addonPublicKey;

  static const defaultCatalogUrl = 'https://raw.githubusercontent.com/CRIZA-LABS/crizavoise-addons-dist/main/catalog.json';
  final String catalogUrl;
  final http.Client _client;
  final List<int> _publicKey; // tests use their own key pair

  /// Connects to the first address of a host that completes the handshake. GitHub's download host has several
  /// addresses; on some networks one of them drops secure connections (seen 2026-11-30: 185.199.109.133 failed,
  /// the other three worked), and Dart otherwise only ever tries the first one.
  static Future<ConnectionTask<Socket>> _connectAnyAddress(Uri url, String? proxyHost, int? proxyPort) async {
    if (proxyHost != null && proxyPort != null) return Socket.startConnect(proxyHost, proxyPort);
    final port = url.hasPort ? url.port : (url.scheme == 'https' ? 443 : 80);
    if (url.scheme != 'https') return Socket.startConnect(url.host, port);
    Object error = SocketException('no address for ${url.host}');
    for (final address in await InternetAddress.lookup(url.host)) {
      try {
        final socket = await SecureSocket.connect(address, port,
            timeout: const Duration(seconds: 15), supportedProtocols: const ['http/1.1']);
        return ConnectionTask.fromSocket(Future<Socket>.value(socket), socket.destroy);
      } catch (e) {
        error = e;
      }
    }
    throw error;
  }

  static String get platform => Platform.isWindows
      ? 'windows'
      : Platform.isMacOS
          ? 'macos'
          : 'linux';

  Future<StoreCatalog> fetchCatalog() async {
    final http.Response body, sig;
    try {
      body = await _client.get(Uri.parse(catalogUrl)).timeout(const Duration(seconds: 15));
      sig = await _client.get(Uri.parse('$catalogUrl.sig')).timeout(const Duration(seconds: 15));
    } catch (_) {
      throw StoreException('offline');
    }
    if (body.statusCode != 200 || sig.statusCode != 200) throw StoreException('offline');
    final ok = await Ed25519().verify(body.bodyBytes,
        signature: Signature(base64Decode(sig.body.trim()),
            publicKey: SimplePublicKey(_publicKey, type: KeyPairType.ed25519)));
    if (!ok) throw StoreException('bad_signature');
    final j = jsonDecode(utf8.decode(body.bodyBytes)) as Map<String, dynamic>;
    final node = (j['runtime'] as Map?)?['node'] as Map?;
    return StoreCatalog(
      node?['version'] as String? ?? '',
      StoreFile.fromJson((node?['files'] as Map?)?[platform]),
      [
        for (final a in (j['addons'] as List? ?? const []))
          if (a is Map && a['id'] is String)
            StoreAddon(
              a['id'] as String,
              a['name'] as String? ?? a['id'] as String,
              a['version'] as String? ?? '0',
              a['description'] as String? ?? '',
              a['notice'] as String? ?? '',
              a['price'] as String? ?? '',
              a['runtime'] as String? ?? 'node',
              StoreFile.fromJson((a['files'] as Map?)?[platform]),
              (a['order'] as num?)?.toInt() ?? 999,
            ),
      ],
    );
  }

  /// Downloads [f] and returns its bytes, or throws if the SHA-256 differs from the signed catalog.
  Future<List<int>> _download(StoreFile f, {void Function(double)? onProgress}) async {
    final req = await _client.send(http.Request('GET', Uri.parse(f.url))).timeout(const Duration(seconds: 30));
    if (req.statusCode != 200) throw StoreException('offline');
    final bytes = <int>[];
    await for (final chunk in req.stream) {
      bytes.addAll(chunk);
      if (f.size > 0) onProgress?.call(bytes.length / f.size);
    }
    if (hash.sha256.convert(bytes).toString() != f.sha256) throw StoreException('bad_download');
    return bytes;
  }

  /// Unzips [zip] into a fresh [dir]; refuses any entry that would land outside it.
  static Future<void> _extract(List<int> zip, Directory dir) async {
    if (await dir.exists()) await dir.delete(recursive: true);
    await dir.create(recursive: true);
    final root = p.normalize(dir.absolute.path);
    for (final entry in ZipDecoder().decodeBytes(zip)) {
      final target = p.normalize(p.join(root, entry.name));
      if (!p.isWithin(root, target)) throw StoreException('install_failed');
      if (entry.isFile) {
        await File(target).parent.create(recursive: true);
        await File(target).writeAsBytes(entry.content as List<int>, flush: true);
      } else {
        await Directory(target).create(recursive: true);
      }
    }
  }

  /// Installed version of the shared Node runtime, or null.
  static Future<String?> runtimeVersion() async {
    try {
      final f = File(p.join((await AddonHost.addonsFolder()).path, '_runtime', 'node', 'runtime.json'));
      return (jsonDecode(await f.readAsString()) as Map)['version'] as String?;
    } catch (_) {
      return null;
    }
  }

  /// Installs or updates the shared runtime when the catalog has a newer one. Running add-ons are stopped first
  /// (Windows cannot replace a running node.exe) and started again afterwards.
  Future<void> ensureRuntime(StoreCatalog c, {void Function(double)? onProgress}) async {
    final have = await runtimeVersion();
    if (have != null && compareVersions(have, c.runtimeVersion) >= 0) return;
    final f = c.runtimeFile;
    if (f == null) throw StoreException('not_available');
    final bytes = await _download(f, onProgress: onProgress);
    final host = AddonHost.instance;
    final running = [for (final m in await host.installed()) if (host.isRunning(m.id)) m];
    for (final m in running) {
      await host.stop(m.id);
    }
    final root = Directory(p.join((await AddonHost.addonsFolder()).path, '_runtime'));
    final fresh = Directory(p.join(root.path, 'node.new'));
    await _extract(bytes, fresh);
    final dest = Directory(p.join(root.path, 'node'));
    if (await dest.exists()) await dest.delete(recursive: true);
    await fresh.rename(dest.path);
    for (final m in running) {
      await host.start(m);
    }
  }

  /// Installs or updates [a]. Its own data folder (e.g. the WhatsApp link) is kept across updates.
  Future<void> install(StoreCatalog c, StoreAddon a, {void Function(String step, double progress)? onProgress}) async {
    final f = a.file;
    if (f == null) throw StoreException('not_available');
    await ensureRuntime(c, onProgress: (v) => onProgress?.call('runtime', v));
    final bytes = await _download(f, onProgress: (v) => onProgress?.call('addon', v));
    final root = await AddonHost.addonsFolder();
    final fresh = Directory(p.join(root.path, '.${a.id}.new'));
    await _extract(bytes, fresh);
    final m = AddonManifest.read(fresh);
    if (m == null || m.id != a.id) {
      await fresh.delete(recursive: true);
      throw StoreException('install_failed');
    }
    final host = AddonHost.instance;
    final wasRunning = host.isRunning(a.id);
    await host.stop(a.id);
    final dest = Directory(p.join(root.path, a.id));
    if (await dest.exists()) {
      final data = Directory(p.join(dest.path, 'data'));
      if (await data.exists()) await data.rename(p.join(fresh.path, 'data'));
      final old = Directory(p.join(root.path, '.${a.id}.old'));
      if (await old.exists()) await old.delete(recursive: true);
      await dest.rename(old.path);
      await fresh.rename(dest.path);
      await old.delete(recursive: true);
    } else {
      await fresh.rename(dest.path);
    }
    if (wasRunning) await host.start(AddonManifest.read(dest)!);
  }

  /// Removes an add-on and its data.
  Future<void> uninstall(String id) async {
    await AddonHost.instance.stop(id);
    final dir = Directory(p.join((await AddonHost.addonsFolder()).path, id));
    if (await dir.exists()) await dir.delete(recursive: true);
  }
}
