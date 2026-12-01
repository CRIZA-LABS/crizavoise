import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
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

  /// Place in the Add-ons list (`store.order` in addon.json, lower first), so the list has one order from the
  /// first frame, before the store catalog arrives.
  final int order;

  AddonManifest._(this.id, this.name, this.version, this.description, this.notice, this.protocol,
      this.entry, this.dir, this.actions, this.order);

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
        ((j['store'] as Map?)?['order'] as num?)?.toInt() ?? 999,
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

  /// When each add-on last crashed and was started again, to stop a restart loop (owner, 2026-12-01).
  final _restarts = <String, List<DateTime>>{};
  static const _maxRestarts = 3;
  static const _restartWindow = Duration(minutes: 10);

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

  // Licence keys and the "start with CrizaVoise" list belong to this installation, not to one company: they live
  // in <data folder>/addons/settings.json, so switching or replacing a company database never loses them. Older
  // versions kept them in the company settings; the first read copies them over (and fills gaps later on).
  static const _settingsFile = 'settings.json';

  Future<File> _file() async => File(p.join((await addonsFolder()).path, _settingsFile));

  Future<Map<String, dynamic>> _readFile() async {
    try {
      final f = await _file();
      if (!await f.exists()) return {};
      return jsonDecode(await f.readAsString()) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  Future<void> _writeFile(Map<String, dynamic> j) async {
    final f = await _file();
    final tmp = File('${f.path}.tmp');
    await tmp.writeAsString(const JsonEncoder.withIndent('  ').convert(j));
    await tmp.rename(f.path);
  }

  Future<Map<String, dynamic>> _legacy(SettingKey key) async {
    try {
      final raw = await BackendServices.settings.getSetting(key);
      return raw == null || raw.isEmpty ? {} : jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  /// [section] is "keys" or "autoStart". Values saved in the file win; ones only in the old company setting are
  /// copied into the file the first time they are seen.
  Future<Map<String, dynamic>> _section(String section) async {
    final all = await _readFile();
    final own = Map<String, dynamic>.from((all[section] as Map?) ?? const {});
    final legacy = await _legacy(section == 'keys' ? SettingKey.addonKeys : SettingKey.addonsAutoStart);
    var changed = false;
    legacy.forEach((k, v) {
      final empty = v == null || (v is String && v.trim().isEmpty);
      if (!own.containsKey(k) && !empty) {
        own[k] = v;
        changed = true;
      }
    });
    if (changed) {
      all[section] = own;
      try {
        await _writeFile(all);
      } catch (_) {}
    }
    return own;
  }

  Future<void> _put(String section, String id, Object value) async {
    final all = await _readFile();
    final own = Map<String, dynamic>.from((all[section] as Map?) ?? const {})..[id] = value;
    all[section] = own;
    await _writeFile(all);
  }

  /// The key for [id]: one saved for that add-on, else the shop's add-on key (stored under "*"), which can cover
  /// several add-ons or all of them.
  Future<String> licenseKey(String id) async {
    final m = await _section('keys');
    final own = (m[id] as String?)?.trim() ?? '';
    return own.isNotEmpty ? own : (m['*'] as String?)?.trim() ?? '';
  }

  Future<String> sharedKey() async => (await _section('keys'))['*'] as String? ?? '';
  Future<void> setSharedKey(String key) => setLicenseKey('*', key);

  Future<void> setLicenseKey(String id, String key) => _put('keys', id, key.trim());

  Future<bool> autoStart(String id) async => (await _section('autoStart'))[id] == true;

  Future<void> setAutoStart(String id, bool on) => _put('autoStart', id, on);

  /// Starts every add-on the person left switched on. Called once after sign-in; never throws.
  Future<void> startAutoStartAddons() async {
    try {
      for (final m in await installed()) {
        if (await autoStart(m.id)) await start(m);
      }
    } catch (_) {}
    _watchWhatsApp();
  }

  /// True while WhatsApp Link runs and is linked to a phone. Screens show their WhatsApp send buttons only then
  /// (owner, 2026-11-30: a shop that linked WhatsApp sends bills that way all day).
  final ValueNotifier<bool> whatsAppLinked = ValueNotifier(false);
  Timer? _waWatch;

  void _watchWhatsApp() {
    _waWatch?.cancel();
    Future<void> check() async {
      whatsAppLinked.value = isRunning(whatsAppLink) && (await status(whatsAppLink)).isReady;
    }

    check();
    _waWatch = Timer.periodic(const Duration(seconds: 20), (_) => check());
  }

  bool isRunning(String id) => _running.containsKey(id);

  static Future<String> nodeRuntimePath() async => p.join(
      (await addonsFolder()).path, '_runtime', 'node', Platform.isWindows ? 'node.exe' : 'bin/node');

  /// [licenseKeyOverride] is for tests; the app uses the saved key.
  Future<void> start(AddonManifest m, {String? licenseKeyOverride}) async {
    if (_running.containsKey(m.id)) return;
    await killLeftovers(m.id); // a browser left by a crash or power cut would lock the add-on's data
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
    unawaited(process.exitCode.then((code) {
      // stop() takes the add-on out of _running before it ends the process, so finding this very process still
      // there means it ended on its own: a crash, a kill or a power-saving hiccup.
      final crashed = identical(_running[m.id]?.process, process);
      if (crashed) _running.remove(m.id);
      if (!ready.isCompleted) ready.completeError(StateError('add-on exited'));
      if (crashed && licenseKeyOverride == null) unawaited(_restartAfterCrash(m, code));
    }));
    final port = await ready.future.timeout(const Duration(seconds: 20), onTimeout: () {
      process.kill();
      throw TimeoutException('add-on did not start');
    });
    _running[m.id] = _Running(process, port, token);
  }

  /// Starts an add-on again after it ended by itself, if the person has it switched on. At most three times in ten
  /// minutes, each after a longer pause, so a broken add-on does not loop.
  Future<void> _restartAfterCrash(AddonManifest m, int exitCode) async {
    if (!await autoStart(m.id)) return;
    final now = DateTime.now();
    final recent = (_restarts[m.id] ?? []).where((t) => now.difference(t) < _restartWindow).toList();
    if (recent.length >= _maxRestarts) return;
    recent.add(now);
    _restarts[m.id] = recent;
    await Future<void>.delayed(Duration(seconds: 3 * recent.length));
    if (_running.containsKey(m.id) || !await autoStart(m.id)) return;
    try {
      await start(m);
      if (m.id == whatsAppLink) _watchWhatsApp();
    } catch (_) {}
  }

  Future<void> stop(String id) async {
    final r = _running.remove(id);
    if (r != null) {
      try {
        await _post(r, '/v1/shutdown', {}).timeout(const Duration(seconds: 3));
      } catch (_) {}
      // The add-on closes its browser first (up to 10 s), so give it time before a hard kill.
      await r.process.exitCode.timeout(const Duration(seconds: 15), onTimeout: () {
        r.process.kill();
        return -1;
      });
    }
    await killLeftovers(id);
  }

  /// Closes programs an add-on left running after a crash, a hard kill or a power cut (for example the hidden
  /// browser of WhatsApp Link). They keep the add-on's files locked, so updates, removal and the next start fail.
  /// Only processes whose command line points inside this add-on's own folder are touched.
  Future<void> killLeftovers(String id) async {
    if (_running.containsKey(id)) return;
    final dir = p.join((await addonsFolder()).path, id);
    try {
      if (Platform.isWindows) {
        final d = dir.replaceAll("'", "''");
        await Process.run('powershell.exe', [
          '-NoProfile', '-NonInteractive', '-Command',
          "Get-CimInstance Win32_Process | Where-Object { \$_.CommandLine -and \$_.CommandLine.Contains('$d') } | "
              'ForEach-Object { Stop-Process -Id \$_.ProcessId -Force -ErrorAction SilentlyContinue }',
        ]).timeout(const Duration(seconds: 20));
      } else {
        await Process.run('pkill', ['-f', dir]).timeout(const Duration(seconds: 5));
      }
    } catch (_) {}
  }

  /// Restarts a running add-on (stop, then start with the saved key).
  Future<void> restart(AddonManifest m) async {
    await stop(m.id);
    await start(m);
  }

  /// WhatsApp Link: forget the saved link and show a fresh QR code, from any state (stuck, error, linked).
  /// Older add-on versions have no /v1/relink, so the app clears the session folder itself.
  Future<void> relink(AddonManifest m) async {
    final r = _running[m.id];
    if (r != null) {
      try {
        final res = await _post(r, '/v1/relink', {}).timeout(const Duration(seconds: 5));
        if (res.statusCode == 200) return;
      } catch (_) {}
    }
    await stop(m.id);
    await deleteWithRetry(Directory(p.join(m.dir.path, 'data', 'session')), id: m.id);
    await start(m);
  }

  /// Deletes [dir], closing leftovers of add-on [id] and retrying while Windows still holds a file.
  Future<void> deleteWithRetry(Directory dir, {String? id}) async {
    for (var i = 0; ; i++) {
      try {
        if (await dir.exists()) await dir.delete(recursive: true);
        return;
      } on FileSystemException {
        if (i >= 5) rethrow;
        if (id != null) await killLeftovers(id);
        await Future<void>.delayed(Duration(milliseconds: 500 * (i + 1)));
      }
    }
  }

  /// Renames [from] to [to], retrying the same way.
  Future<void> renameWithRetry(Directory from, String to, {String? id}) async {
    for (var i = 0; ; i++) {
      try {
        await from.rename(to);
        return;
      } on FileSystemException {
        if (i >= 5) rethrow;
        if (id != null) await killLeftovers(id);
        await Future<void>.delayed(Duration(milliseconds: 500 * (i + 1)));
      }
    }
  }

  Future<AddonStatus> status(String id) async {
    final r = _running[id];
    if (r == null) {
      if (id == whatsAppLink) whatsAppLinked.value = false;
      return AddonStatus.stopped;
    }
    try {
      final res = await http
          .get(Uri.parse('http://127.0.0.1:${r.port}/v1/status'), headers: _auth(r))
          .timeout(const Duration(seconds: 4));
      final j = jsonDecode(res.body) as Map<String, dynamic>;
      final st = AddonStatus(j['state'] as String? ?? 'error',
          qr: j['qr'] as String?, me: j['me'] as String?, error: j['error'] as String?);
      if (id == whatsAppLink) whatsAppLinked.value = st.isReady;
      return st;
    } catch (_) {
      if (id == whatsAppLink) whatsAppLinked.value = false;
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
