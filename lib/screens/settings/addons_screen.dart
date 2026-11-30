import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr/qr.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/addons/addon_store.dart';
import 'package:crizavoise/addons/device_code.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/theme/tokens.dart';

/// Settings -> Add-ons: the add-on store. One add-on key at the top (it can unlock one add-on, several or all),
/// then every add-on with Install / Update / Start / Remove. Installing downloads the add-on (and once, the shared
/// runtime), checks it against the catalog signed by Criza Labs, and starts it when the key covers it.
class AddonsScreen extends StatefulWidget {
  /// For tests: a store with another catalog URL.
  final AddonStore? store;
  const AddonsScreen({super.key, this.store});

  @override
  State<AddonsScreen> createState() => _AddonsScreenState();
}

class _AddonsScreenState extends State<AddonsScreen> {
  final _host = AddonHost.instance;
  late final AddonStore _store = widget.store ?? AddonStore();
  final _keyCtrl = TextEditingController();
  AddonKeyInfo? _key;
  String? _deviceCode; // this computer's code, for keys locked to it
  StoreCatalog? _catalog;
  String? _storeError; // offline | bad_signature
  bool _loadingStore = true;
  List<AddonManifest> _installed = const [];
  final _status = <String, AddonStatus>{};
  final _auto = <String, bool>{};
  final _busy = <String, double?>{}; // id -> progress (null = working, no number)
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _loadKey();
    _reload();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _refreshStatus());
  }

  @override
  void dispose() {
    _poll?.cancel();
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadKey() async {
    final code = await thisDeviceCode();
    if (mounted) setState(() => _deviceCode = code);
    _keyCtrl.text = await _host.sharedKey();
    final info = _keyCtrl.text.trim().isEmpty ? null : await AddonKeyInfo.check(_keyCtrl.text);
    if (mounted) setState(() => _key = info);
  }

  Future<void> _reload() async {
    await _loadInstalled();
    setState(() {
      _loadingStore = true;
      _storeError = null;
    });
    try {
      final c = await _store.fetchCatalog();
      if (mounted) setState(() => _catalog = c);
    } on StoreException catch (e) {
      if (mounted) setState(() => _storeError = e.code);
    } finally {
      if (mounted) setState(() => _loadingStore = false);
    }
  }

  Future<void> _loadInstalled() async {
    final list = await _host.installed();
    for (final m in list) {
      _auto[m.id] = await _host.autoStart(m.id);
    }
    if (mounted) setState(() => _installed = list);
    await _refreshStatus();
  }

  Future<void> _refreshStatus() async {
    for (final m in _installed) {
      _status[m.id] = await _host.status(m.id);
    }
    if (mounted) setState(() {});
  }

  AddonManifest? _installedById(String id) {
    for (final m in _installed) {
      if (m.id == id) return m;
    }
    return null;
  }

  void _snack(String text) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  String _storeErrorText(AppLocalizations l10n, String code) => switch (code) {
        'bad_signature' || 'bad_download' => l10n.addonsStoreUntrusted,
        'not_available' => l10n.addonsNotForThisComputer,
        'offline' => l10n.addonsStoreOffline,
        _ => l10n.addonsInstallFailed,
      };

  Future<void> _saveKey() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _keyCtrl.text.trim();
    final info = text.isEmpty ? null : await AddonKeyInfo.check(text);
    if (info != null && !info.valid && info.reason != 'expired' && info.reason != 'other_device') {
      setState(() => _key = info);
      return;
    }
    await _host.setSharedKey(text);
    setState(() => _key = info);
    // A new key takes effect at the next start: restart what runs, start what it now unlocks.
    for (final m in _installed) {
      if (_host.isRunning(m.id)) {
        await _host.stop(m.id);
        await _host.start(m);
      } else if (info != null && info.covers(m.id)) {
        await _host.setAutoStart(m.id, true);
        _auto[m.id] = true;
        try {
          await _host.start(m);
        } catch (_) {}
      }
    }
    await _refreshStatus();
    _snack(l10n.addonsKeySaved);
  }

  Future<void> _install(StoreAddon a) async {
    final l10n = AppLocalizations.of(context)!;
    final c = _catalog;
    if (c == null) return;
    // Add-ons install only with a key that covers them (owner decision 2026-11-30).
    if (!(_key?.covers(a.id) ?? false)) {
      _snack(l10n.addonsKeyNeededToInstall);
      return;
    }
    setState(() => _busy[a.id] = 0);
    try {
      await _store.install(c, a, onProgress: (step, v) {
        if (mounted) setState(() => _busy[a.id] = v);
      });
      await _loadInstalled();
      final m = _installedById(a.id);
      if (m != null && (_key?.covers(a.id) ?? false)) {
        await _host.setAutoStart(a.id, true);
        _auto[a.id] = true;
        if (!_host.isRunning(a.id)) await _host.start(m);
      }
      _snack(l10n.addonsInstalledName(a.name, a.version));
    } on StoreException catch (e) {
      _snack(_storeErrorText(l10n, e.code));
    } catch (_) {
      _snack(l10n.addonsInstallFailed);
    } finally {
      if (mounted) setState(() => _busy.remove(a.id));
      await _refreshStatus();
    }
  }

  Future<void> _updateAll(List<StoreAddon> updates) async {
    for (final a in updates) {
      await _install(a);
    }
  }

  Future<void> _remove(AddonManifest m) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.addonsRemoveTitle(m.name)),
        content: Text(l10n.addonsRemoveBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.addonsRemove)),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy[m.id] = null);
    try {
      await _store.uninstall(m.id);
    } catch (_) {
      _snack(l10n.addonsInstallFailed);
    }
    if (mounted) setState(() => _busy.remove(m.id));
    await _loadInstalled();
  }

  Future<void> _run(String id, Future<void> Function() action) async {
    setState(() => _busy[id] = null);
    try {
      await action();
    } catch (_) {
      if (mounted) _snack(AppLocalizations.of(context)!.addonsStartFailed);
    } finally {
      if (mounted) setState(() => _busy.remove(id));
      await _refreshStatus();
    }
  }

  Future<void> _openFolder() async {
    final dir = await AddonHost.addonsFolder();
    if (Platform.isWindows) {
      await Process.run('explorer', [dir.path]);
    } else {
      await launchUrl(Uri.file(dir.path));
    }
  }

  // The email carries this computer's code, so a key can be locked to it.
  void _askForKey(String what) => launchUrl(Uri.parse('mailto:${AppConfig.businessEmail}'
      '?subject=${Uri.encodeComponent('CrizaVoise add-on key: $what')}'
      '${_deviceCode == null ? '' : '&body=${Uri.encodeComponent('Computer code: $_deviceCode')}'}'));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final catalog = _catalog;
    // Store add-ons first (in the store's order), then installed ones the store doesn't list.
    final ids = <String>[
      ...?catalog?.addons.map((a) => a.id),
      for (final m in _installed)
        if (catalog?.byId(m.id) == null) m.id,
    ];
    final updates = [
      for (final m in _installed)
        if (catalog?.byId(m.id) case final a? when compareVersions(a.version, m.version) > 0) a,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsNavAddonsLabel),
        actions: [
          if (updates.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: CvSpace.sm),
              child: FilledButton.icon(
                onPressed: _busy.isEmpty ? () => _updateAll(updates) : null,
                icon: const Icon(Icons.system_update_alt_rounded, size: 18),
                label: Text(l10n.addonsUpdateAll(updates.length)),
              ),
            ),
          IconButton(tooltip: l10n.addonsReload, onPressed: _reload, icon: const Icon(Icons.refresh_rounded)),
          IconButton(tooltip: l10n.addonsOpenFolder, onPressed: _openFolder, icon: const Icon(Icons.folder_open_rounded)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(CvSpace.lg),
        children: [
          Text(l10n.addonsIntro, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: CvSpace.md),
          _keyCard(l10n, scheme),
          const SizedBox(height: CvSpace.lg),
          if (_loadingStore && ids.isEmpty) const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
          if (_storeError != null)
            Card(
              color: scheme.surfaceContainerHighest,
              child: ListTile(
                leading: Icon(_storeError == 'offline' ? Icons.cloud_off_rounded : Icons.gpp_bad_outlined),
                title: Text(_storeErrorText(l10n, _storeError!)),
                trailing: TextButton(onPressed: _reload, child: Text(l10n.addonsRetry)),
              ),
            ),
          for (final id in ids) _addonCard(l10n, scheme, catalog?.byId(id), _installedById(id)),
          if (!_loadingStore && ids.isEmpty && _storeError == null)
            Text(l10n.addonsNone, style: TextStyle(color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _keyCard(AppLocalizations l10n, ColorScheme scheme) {
    final k = _key;
    String? line;
    Color? color;
    if (k != null) {
      if (k.valid) {
        final names = k.addons.contains('*')
            ? l10n.addonsKeyAll
            : k.addons.map((id) => _catalog?.byId(id)?.name ?? _installedById(id)?.name ?? id).join(', ');
        line = l10n.addonsKeyValid(k.name ?? '', names, k.expires ?? l10n.addonsKeyNoExpiry);
        color = CrizaTokens.of(context).success;
      } else {
        line = switch (k.reason) {
          'expired' => l10n.addonsKeyExpired(k.expires ?? ''),
          'other_device' => l10n.addonsKeyOtherDevice,
          _ => l10n.addonsKeyInvalid,
        };
        color = scheme.error;
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(CvSpace.lg),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.key_rounded),
            const SizedBox(width: CvSpace.sm),
            Expanded(child: Text(l10n.addonsKeyTitle, style: Theme.of(context).textTheme.titleMedium)),
            TextButton(onPressed: () => launchUrl(Uri.parse('${AppConfig.addonsUrl}#trial')), child: Text(l10n.addonsFreeTrial)),
            TextButton(onPressed: () => _askForKey('all add-ons'), child: Text(l10n.addonsGetKey)),
          ]),
          const SizedBox(height: CvSpace.xs),
          Text(l10n.addonsKeyHelp, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: CvSpace.md),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _keyCtrl,
                decoration: const InputDecoration(hintText: 'CVA1.…', isDense: true),
                onSubmitted: (_) => _saveKey(),
              ),
            ),
            const SizedBox(width: CvSpace.sm),
            FilledButton(onPressed: _saveKey, child: Text(l10n.actionSave)),
          ]),
          if (line != null) ...[
            const SizedBox(height: CvSpace.sm),
            Text(line, style: TextStyle(color: color)),
          ],
          if (_deviceCode != null) ...[
            const SizedBox(height: CvSpace.sm),
            Row(children: [
              Icon(Icons.computer_rounded, size: 18, color: scheme.onSurfaceVariant),
              const SizedBox(width: CvSpace.xs),
              Flexible(
                child: Text(l10n.addonsDeviceCode(_deviceCode!),
                    style: TextStyle(color: scheme.onSurfaceVariant)),
              ),
              IconButton(
                tooltip: l10n.actionCopy,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.copy_rounded, size: 16),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _deviceCode!));
                  _snack(l10n.addonsDeviceCodeCopied);
                },
              ),
            ]),
          ],
        ]),
      ),
    );
  }

  Widget _addonCard(AppLocalizations l10n, ColorScheme scheme, StoreAddon? store, AddonManifest? m) {
    final id = store?.id ?? m!.id;
    final name = store?.name ?? m!.name;
    final description = store?.description ?? m!.description;
    final notice = store?.notice ?? m?.notice ?? '';
    final st = _status[id] ?? AddonStatus.stopped;
    final running = _host.isRunning(id);
    final busy = _busy.containsKey(id);
    final progress = _busy[id];
    final covered = _key?.covers(id) ?? false;
    final update = (store != null && m != null && compareVersions(store.version, m.version) > 0) ? store : null;
    final stateText = m == null
        ? null
        : switch (st.state) {
            'stopped' => l10n.addonsStateStopped,
            'locked' => l10n.addonsStateLocked,
            'starting' || 'disconnected' => l10n.addonsStateStarting,
            'qr' => l10n.addonsStateQr,
            'ready' => id == AddonHost.whatsAppLink ? l10n.addonsStateReady(st.me == null ? '' : '+${st.me}') : l10n.addonsStateOn,
            _ => l10n.addonsStateError(st.error ?? ''),
          };
    return Card(
      margin: const EdgeInsets.only(bottom: CvSpace.md),
      child: Padding(
        padding: const EdgeInsets.all(CvSpace.lg),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(CvRadius.md)),
              child: Icon(id == AddonHost.whatsAppLink ? Icons.chat_rounded : id == 'barcode-labels' ? Icons.qr_code_2_rounded : Icons.extension_rounded,
                  color: scheme.onPrimaryContainer),
            ),
            const SizedBox(width: CvSpace.md),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 2),
                Wrap(spacing: CvSpace.sm, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  if (m != null) _chip(l10n.addonsInstalledVersion(m.version), scheme.secondaryContainer, scheme.onSecondaryContainer),
                  if (update != null) _chip(l10n.addonsUpdateTo(update.version), scheme.tertiaryContainer, scheme.onTertiaryContainer),
                  if (store != null && m == null && store.price.isNotEmpty) _chip(store.price, scheme.surfaceContainerHighest, scheme.onSurface),
                  if (!covered) _chip(l10n.addonsNeedsKey, scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
                  if (stateText != null)
                    Text(stateText, style: TextStyle(color: st.isReady ? CrizaTokens.of(context).success : scheme.onSurfaceVariant)),
                ]),
              ]),
            ),
          ]),
          if (description.isNotEmpty) ...[
            const SizedBox(height: CvSpace.sm),
            Text(description),
          ],
          if (notice.isNotEmpty) ...[
            const SizedBox(height: CvSpace.sm),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.info_outline_rounded, size: 18, color: scheme.error),
              const SizedBox(width: CvSpace.xs),
              Expanded(child: Text(notice, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13))),
            ]),
          ],
          if (m == null && store != null && !covered) ...[
            const SizedBox(height: CvSpace.sm),
            Text(l10n.addonsKeyNeededToInstall, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
          ],
          if (busy) ...[
            const SizedBox(height: CvSpace.md),
            LinearProgressIndicator(value: progress),
          ],
          const SizedBox(height: CvSpace.md),
          Wrap(spacing: CvSpace.sm, runSpacing: CvSpace.sm, crossAxisAlignment: WrapCrossAlignment.center, children: [
            if (m == null && store != null)
              FilledButton.icon(
                onPressed: busy || !covered || store.file == null || _catalog == null ? null : () => _install(store),
                icon: const Icon(Icons.download_rounded, size: 18),
                label: Text(store.file == null ? l10n.addonsNotForThisComputer : l10n.addonsInstall),
              ),
            if (update != null)
              FilledButton.icon(
                onPressed: busy ? null : () => _install(update),
                icon: const Icon(Icons.system_update_alt_rounded, size: 18),
                label: Text(l10n.addonsUpdateTo(update.version)),
              ),
            if (m != null && !running)
              OutlinedButton.icon(
                onPressed: busy ? null : () => _run(id, () => _host.start(m)),
                icon: const Icon(Icons.play_arrow_rounded, size: 18),
                label: Text(l10n.addonsStart),
              ),
            if (m != null && running)
              OutlinedButton.icon(
                onPressed: busy ? null : () => _run(id, () => _host.stop(id)),
                icon: const Icon(Icons.stop_rounded, size: 18),
                label: Text(l10n.addonsStop),
              ),
            if (st.isReady && id == AddonHost.whatsAppLink)
              TextButton(onPressed: busy ? null : () => _run(id, () => _host.logout(id)), child: Text(l10n.addonsUnlink)),
            if (!covered) TextButton(onPressed: () => _askForKey(name), child: Text(l10n.addonsGetKey)),
            TextButton.icon(
              onPressed: () => launchUrl(Uri.parse('${AppConfig.addonsUrl}#$id')),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(l10n.addonsMoreDetails),
            ),
            if (m != null)
              TextButton(
                onPressed: busy ? null : () => _remove(m),
                style: TextButton.styleFrom(foregroundColor: scheme.error),
                child: Text(l10n.addonsRemove),
              ),
          ]),
          if (m != null)
            SwitchListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              value: _auto[id] ?? false,
              title: Text(l10n.addonsAutoStart),
              onChanged: (on) async {
                setState(() => _auto[id] = on);
                await _host.setAutoStart(id, on);
              },
            ),
          if (st.state == 'qr' && st.qr != null) ...[
            const SizedBox(height: CvSpace.sm),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(CvRadius.md)),
                padding: const EdgeInsets.all(12),
                child: SizedBox.square(dimension: 220, child: CustomPaint(painter: _QrPainter(st.qr!))),
              ),
              const SizedBox(width: CvSpace.lg),
              Expanded(child: Text(l10n.addonsScanHelp)),
            ]),
          ],
        ]),
      ),
    );
  }

  Widget _chip(String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
        child: Text(text, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600)),
      );
}

/// Draws a QR code (the `qr` package only encodes it).
class _QrPainter extends CustomPainter {
  final String data;
  _QrPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final image = QrImage(QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.L));
    final n = image.moduleCount;
    final cell = size.width / n;
    final paint = Paint()..color = Colors.black;
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        if (image.isDark(y, x)) canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell + 0.3, cell + 0.3), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.data != data;
}
