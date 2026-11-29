import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:crizavoise/addons/addon_actions.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/services/backend_services.dart';

/// An installed add-on, read from `<data folder>/addons/<id>/addon.json`.
class AddonManifest {
  final String id, name, version, description, notice;
  final int protocol;
  final List<String> entry;
  final Directory dir;

  /// Raw `actions` from addon.json (see addon_actions.dart).
  final List<Object?> actions;

  AddonManifest._(this.id, this.name, this.version, this.description, this.notice, this.protocol,
      this.entry, this.dir, this.actions);

  static AddonManifest? read(Directory dir) {
    try {
      final j = jsonDecode(File(p.join(dir.path, 'addon.json')).readAsStringSync()) as Map<String, dynamic>;
      final entry = (j['entry'] as List).cast<String>();
      if (entry.isEmpty) return null;
      return AddonManifest._(
        j['id'] as String,
        j['name'] as String? ?? j['id'] as String,
        j['version'] as String? ?? '',
        j['description'] as String? ?? '',
        j['notice'] as String? ?? '',
        (j['protocol'] as num?)?.toInt() ?? 0,
        entry,
        dir,
        (j['actions'] as List?) ?? const [],
      );
    } catch (_) {
      return null;
    }
  }
}

/// What a running add-on reports (`GET /v1/status`).
class AddonStatus {
  /// stopped, locked, starting, qr, ready, disconnected, error
  final String state;
  final String? qr, me, error;
  const AddonStatus(this.state, {this.qr, this.me, this.error});
  static const stopped = AddonStatus('stopped');
  bool get isReady => state == 'ready';
}

class _Running {
  final Process process;
  final int port;
  final String token;
  _Running(this.process, this.port, this.token);
}

/// Runs optional add-ons: separate programs (often closed source, paid) that CrizaVoise starts and talks to over
/// HTTP on 127.0.0.1, following add-on protocol v1 (private repo CRIZA-LABS/crizavoise-addons, PROTOCOL.md).
/// Nothing runs unless the person installed an add-on folder and pressed Start.
class AddonHost {
  AddonHost._();
  static final instance = AddonHost._();

  static const protocolVersion = 1;
  static const whatsAppLink = 'whatsapp-link';

  final _running = <String, _Running>{};

  static Future<Directory> addonsFolder() async {
    final dir = Directory(p.join((await getApplicationSupportDirectory()).path, 'addons'));
    await dir.create(recursive: true);
    return dir;
  }

  Future<List<AddonManifest>> installed() async {
    final root = await addonsFolder();
    final list = <AddonManifest>[];
    await for (final e in root.list()) {
      // _runtime (shared Node) and .<id>.new/.old (installs in progress) are not add-ons.
      final name = p.basename(e.path);
      if (e is Directory && !name.startsWith('_') && !name.startsWith('.')) {
        final m = AddonManifest.read(e);
        if (m != null && m.protocol == protocolVersion) list.add(m);
      }
    }
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  // Licence keys and the "start with CrizaVoise" list live in settings (JSON).
  Future<Map<String, dynamic>> _json(SettingKey key) async {
    try {
      final raw = await BackendServices.settings.getSetting(key);
      return raw == null || raw.isEmpty ? {} : jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  /// The key for [id]: one saved for that add-on, else the shop's add-on key (stored under "*"), which can cover
  /// several add-ons or all of them.
  Future<String> licenseKey(String id) async {
    final m = await _json(SettingKey.addonKeys);
    final own = (m[id] as String?)?.trim() ?? '';
    return own.isNotEmpty ? own : (m['*'] as String?)?.trim() ?? '';
  }

  Future<String> sharedKey() async => (await _json(SettingKey.addonKeys))['*'] as String? ?? '';
  Future<void> setSharedKey(String key) => setLicenseKey('*', key);

  Future<void> setLicenseKey(String id, String key) async {
    final m = await _json(SettingKey.addonKeys)..[id] = key.trim();
    await BackendServices.settings.setSetting(SettingKey.addonKeys, jsonEncode(m));
  }

  Future<bool> autoStart(String id) async => (await _json(SettingKey.addonsAutoStart))[id] == true;

  Future<void> setAutoStart(String id, bool on) async {
    final m = await _json(SettingKey.addonsAutoStart)..[id] = on;
    await BackendServices.settings.setSetting(SettingKey.addonsAutoStart, jsonEncode(m));
  }

  /// Starts every add-on the person left switched on. Called once after sign-in; never throws.
  Future<void> startAutoStartAddons() async {
    try {
      for (final m in await installed()) {
        if (await autoStart(m.id)) await start(m);
      }
    } catch (_) {}
  }

  bool isRunning(String id) => _running.containsKey(id);

  static Future<String> nodeRuntimePath() async => p.join(
      (await addonsFolder()).path, '_runtime', 'node', Platform.isWindows ? 'node.exe' : 'bin/node');

  /// [licenseKeyOverride] is for tests; the app uses the saved key.
  Future<void> start(AddonManifest m, {String? licenseKeyOverride}) async {
    if (_running.containsKey(m.id)) return;
    // "@node": the shared runtime the store installs once, so add-on downloads stay small.
    final exe = m.entry.first == '@node' ? await nodeRuntimePath() : p.join(m.dir.path, m.entry.first);
    if (!await File(exe).exists()) throw StateError('runtime missing: $exe');
    final args = [
      ...m.entry.skip(1).map((a) => p.join(m.dir.path, a)),
      '--port', '0',
      '--token', _newToken(),
      '--data', p.join(m.dir.path, 'data'),
    ];
    final token = args[args.indexOf('--token') + 1];
    final process = await Process.start(exe, args,
        workingDirectory: m.dir.path,
        environment: {'CRIZAVOISE_ADDON_KEY': licenseKeyOverride ?? await licenseKey(m.id)});
    final ready = Completer<int>();
    process.stdout.transform(utf8.decoder).transform(const LineSplitter()).listen((line) {
      const tag = 'CRIZAVOISE_ADDON_READY ';
      if (!ready.isCompleted && line.startsWith(tag)) {
        try {
          ready.complete((jsonDecode(line.substring(tag.length))['port'] as num).toInt());
        } catch (e) {
          ready.completeError(e);
        }
      }
    });
    process.stderr.drain<void>();
    unawaited(process.exitCode.then((_) {
      _running.remove(m.id);
      if (!ready.isCompleted) ready.completeError(StateError('add-on exited'));
    }));
    final port = await ready.future.timeout(const Duration(seconds: 20), onTimeout: () {
      process.kill();
      throw TimeoutException('add-on did not start');
    });
    _running[m.id] = _Running(process, port, token);
  }

  Future<void> stop(String id) async {
    final r = _running.remove(id);
    if (r == null) return;
    try {
      await _post(r, '/v1/shutdown', {}).timeout(const Duration(seconds: 3));
    } catch (_) {}
    await r.process.exitCode.timeout(const Duration(seconds: 5), onTimeout: () {
      r.process.kill();
      return -1;
    });
  }

  Future<AddonStatus> status(String id) async {
    final r = _running[id];
    if (r == null) return AddonStatus.stopped;
    try {
      final res = await http
          .get(Uri.parse('http://127.0.0.1:${r.port}/v1/status'), headers: _auth(r))
          .timeout(const Duration(seconds: 4));
      final j = jsonDecode(res.body) as Map<String, dynamic>;
      return AddonStatus(j['state'] as String? ?? 'error',
          qr: j['qr'] as String?, me: j['me'] as String?, error: j['error'] as String?);
    } catch (_) {
      return const AddonStatus('error', error: 'no_answer');
    }
  }

  Future<void> logout(String id) async {
    final r = _running[id];
    if (r != null) await _post(r, '/v1/logout', {});
  }

  /// Sends through WhatsApp Link when it is running and linked. Returns null on success, else the add-on's error
  /// code (`not_ready`, `not_on_whatsapp`, ...); the caller then falls back to the normal share flow.
  Future<String?> sendWhatsApp({required String phoneDigits, String? filePath, String? fileName, String? caption}) async {
    final r = _running[whatsAppLink];
    if (r == null) return 'not_running';
    try {
      final res = await _post(r, '/v1/send', {
        'phone': phoneDigits,
        if (filePath != null) 'filePath': filePath,
        if (fileName != null) 'fileName': fileName,
        if (caption != null) 'caption': caption,
      }).timeout(const Duration(seconds: 90));
      final j = jsonDecode(res.body) as Map<String, dynamic>;
      return j['ok'] == true ? null : (j['error'] as String? ?? 'failed');
    } catch (_) {
      return 'failed';
    }
  }

  /// Runs an add-on action (`POST /v1/actions/<id>`); the add-on answers with a PDF or an error code.
  Future<AddonActionResult> runAction(String addonId, String actionId, Map<String, Object?> payload) async {
    final r = _running[addonId];
    if (r == null) return const AddonActionResult(error: 'not_running');
    try {
      final res = await _post(r, '/v1/actions/$actionId', payload).timeout(const Duration(minutes: 3));
      return AddonActionResult.fromBody(res.body);
    } catch (_) {
      return const AddonActionResult(error: 'failed');
    }
  }

  Future<bool> whatsAppReady() async => isRunning(whatsAppLink) && (await status(whatsAppLink)).isReady;

  Map<String, String> _auth(_Running r) => {'Authorization': 'Bearer ${r.token}'};

  Future<http.Response> _post(_Running r, String path, Map<String, dynamic> body) => http.post(
        Uri.parse('http://127.0.0.1:${r.port}$path'),
        headers: {..._auth(r), 'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

  static String _newToken() {
    final rnd = Random.secure();
    return base64Url.encode(List<int>.generate(24, (_) => rnd.nextInt(256))).replaceAll('=', '');
  }
}
