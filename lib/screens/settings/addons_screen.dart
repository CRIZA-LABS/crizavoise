import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:qr/qr.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/addons/addon_store.dart';
import 'package:crizavoise/addons/device_code.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/screens/settings/customization_screen.dart';
import 'package:crizavoise/theme/tokens.dart';

/// Settings -> Add-ons: the add-on store. One add-on key at the top (it can unlock one add-on, several or all),
/// then every add-on with Install / Update / Start / Remove. Installing downloads the add-on (and once, the shared
/// runtime), checks it against the catalog signed by Criza Labs, and starts it when the key covers it.
class AddonsScreen extends StatefulWidget {
  /// For tests: a store with another catalog URL.
  final AddonStore? store;

  /// Custom-work card to mark (a Settings link pointed here), or null.
  final int? customWorkHighlight;
  const AddonsScreen({super.key, this.store, this.customWorkHighlight});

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
    // One order from the first frame (the add-on's own order number, then its name), so cards never jump when the
    // store catalog arrives a moment later.
    final ids = <String>{...?catalog?.addons.map((a) => a.id), for (final m in _installed) m.id}.toList()
      ..sort((a, b) {
        int order(String id) => _installedById(id)?.order ?? catalog?.byId(id)?.order ?? 999;
        String name(String id) => (_installedById(id)?.name ?? catalog?.byId(id)?.name ?? id).toLowerCase();
        final c = order(a).compareTo(order(b));
        return c != 0 ? c : name(a).compareTo(name(b));
      });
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
          _keyCard(l10n, scheme),
          const SizedBox(height: CvSpace.lg),
          if (_loadingStore && ids.isEmpty) const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
          if (_storeError != null)
            Padding(
              padding: const EdgeInsets.only(bottom: CvSpace.sm),
              child: Card(
                color: scheme.surfaceContainerHighest,
                child: ListTile(
                  dense: true,
                  leading: Icon(_storeError == 'offline' ? Icons.cloud_off_rounded : Icons.gpp_bad_outlined),
                  title: Text(_storeErrorText(l10n, _storeError!)),
                  trailing: TextButton(onPressed: _reload, child: Text(l10n.addonsRetry)),
                ),
              ),
            ),
          if (ids.isNotEmpty)
            LayoutBuilder(builder: (context, c) {
              final cols = (c.maxWidth / 340).floor().clamp(1, 4);
              final w = (c.maxWidth - (cols - 1) * CvSpace.md) / cols;
              return Wrap(
                spacing: CvSpace.md,
                runSpacing: CvSpace.md,
                children: [
                  for (final id in ids)
                    SizedBox(width: w, child: _addonCard(l10n, scheme, catalog?.byId(id), _installedById(id))),
                ],
              );
            }),
          if (!_loadingStore && ids.isEmpty && _storeError == null)
            Text(l10n.addonsNone, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: CvSpace.xl),
          CustomWorkSection(highlightIndex: widget.customWorkHighlight),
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
    final small = TextStyle(color: scheme.onSurfaceVariant, fontSize: 12);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(CvSpace.md, CvSpace.sm, CvSpace.sm, CvSpace.sm),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.key_rounded, size: 18),
            const SizedBox(width: CvSpace.sm),
            Text(l10n.addonsKeyTitle, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(width: CvSpace.md),
            Expanded(
              child: TextField(
                controller: _keyCtrl,
                style: const TextStyle(fontSize: 13),
                decoration: const InputDecoration(hintText: 'CVA1.…', isDense: true),
                onSubmitted: (_) => _saveKey(),
              ),
            ),
            const SizedBox(width: CvSpace.sm),
            FilledButton(onPressed: _saveKey, child: Text(l10n.actionSave)),
            TextButton(onPressed: () => launchUrl(Uri.parse('${AppConfig.addonsUrl}#trial')), child: Text(l10n.addonsFreeTrial)),
            TextButton(onPressed: () => _askForKey('all add-ons'), child: Text(l10n.addonsGetKey)),
          ]),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(spacing: CvSpace.md, crossAxisAlignment: WrapCrossAlignment.center, children: [
              if (line != null) Text(line, style: TextStyle(color: color, fontSize: 12)),
              if (line == null) Text(l10n.addonsKeyHelp, style: small),
              if (_deviceCode != null)
                InkWell(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: _deviceCode!));
                    _snack(l10n.addonsDeviceCodeCopied);
                  },
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.computer_rounded, size: 14, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(l10n.addonsDeviceCode(_deviceCode!), style: small),
                    const SizedBox(width: 4),
                    Icon(Icons.copy_rounded, size: 12, color: scheme.onSurfaceVariant),
                  ]),
                ),
            ]),
          ),
        ]),
      ),
    );
  }

  String? _stateText(AppLocalizations l10n, String id, AddonStatus st) => switch (st.state) {
        'stopped' => l10n.addonsStateStopped,
        'locked' => l10n.addonsStateLocked,
        'starting' || 'disconnected' => l10n.addonsStateStarting,
        'qr' => l10n.addonsStateQr,
        'ready' => id == AddonHost.whatsAppLink ? l10n.addonsStateReady(st.me == null ? '' : '+${st.me}') : l10n.addonsStateOn,
        _ => l10n.addonsStateError(st.error ?? ''),
      };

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
    final stateText = m == null ? null : _stateText(l10n, id, st);
    final isWa = id == AddonHost.whatsAppLink;
    final dotColor = st.isReady
        ? CrizaTokens.of(context).success
        : (st.state == 'error' || st.state == 'locked')
            ? scheme.error
            : scheme.outline;

    // The one main action of the card (install, update, link, get a key); on/off is the switch, the rest is in ⋮.
    Widget? primary;
    if (m == null && store != null) {
      primary = covered
          ? FilledButton.icon(
              onPressed: busy || store.file == null || _catalog == null ? null : () => _install(store),
              icon: const Icon(Icons.download_rounded, size: 16),
              label: Text(store.file == null ? l10n.addonsNotForThisComputer : l10n.addonsInstall),
            )
          : FilledButton.tonalIcon(
              onPressed: () => _askForKey(name),
              icon: const Icon(Icons.key_rounded, size: 16),
              label: Text(l10n.addonsGetKey),
            );
    } else if (update != null) {
      primary = FilledButton.icon(
        onPressed: busy ? null : () => _install(update),
        icon: const Icon(Icons.system_update_alt_rounded, size: 16),
        label: Text(l10n.addonsUpdateTo(update.version)),
      );
    } else if (m != null && isWa && running && !st.isReady) {
      primary = FilledButton.icon(
        onPressed: () => _openWhatsAppSettings(m),
        icon: const Icon(Icons.qr_code_2_rounded, size: 16),
        label: Text(st.state == 'qr' ? l10n.addonsScanQr : l10n.addonsWaSettings),
      );
    } else if (m != null && isWa) {
      primary = OutlinedButton.icon(
        onPressed: () => _openWhatsAppSettings(m),
        icon: const Icon(Icons.settings_outlined, size: 16),
        label: Text(l10n.addonsWaSettings),
      );
    }

    final theme = Theme.of(context);
    final installed = m != null;
    final statusText = !installed
        ? (store?.price.isNotEmpty ?? false ? store!.price : l10n.addonsNotInstalled)
        : !covered
            ? l10n.addonsNeedsKey
            : stateText ?? '';
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(CvRadius.md),
        border: Border.all(color: running && st.isReady ? CrizaTokens.of(context).success.withValues(alpha: .5) : scheme.outlineVariant),
      ),
      padding: const EdgeInsets.fromLTRB(CvSpace.md, CvSpace.md, CvSpace.sm, CvSpace.md),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(CvRadius.sm)),
            child: Icon(isWa ? Icons.chat_rounded : id == 'barcode-labels' ? Icons.qr_code_2_rounded : Icons.extension_rounded,
                size: 22, color: scheme.onPrimaryContainer),
          ),
          const SizedBox(width: CvSpace.sm),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium)),
                if (notice.isNotEmpty)
                  Tooltip(
                    message: notice,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Icon(Icons.info_outline_rounded, size: 15, color: scheme.onSurfaceVariant),
                    ),
                  ),
              ]),
              const SizedBox(height: 2),
              Row(children: [
                Icon(Icons.circle, size: 8, color: installed ? dotColor : scheme.outlineVariant),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(statusText,
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant)),
                ),
                if (installed) Text('  ·  v${m.version}', style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
              ]),
            ]),
          ),
          if (installed)
            Tooltip(
              message: covered ? (running ? l10n.addonsSwitchOff : l10n.addonsSwitchOn) : l10n.addonsNeedsKey,
              child: Switch(
                value: running,
                onChanged: !covered || busy ? null : (on) => _toggle(m, on),
              ),
            ),
        ]),
        if (description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: CvSpace.sm, right: CvSpace.sm),
            child: Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant, height: 1.4)),
          ),
        if (busy)
          Padding(
            padding: const EdgeInsets.only(top: CvSpace.sm, right: CvSpace.sm),
            child: LinearProgressIndicator(value: progress),
          ),
        const SizedBox(height: CvSpace.sm),
        Row(children: [
          if (primary != null) primary,
          const Spacer(),
          PopupMenuButton<String>(
            tooltip: l10n.addonsMoreActions,
            icon: const Icon(Icons.more_horiz_rounded, size: 20),
            onSelected: (v) async {
              switch (v) {
                case 'restart':
                  _run(id, () => _host.restart(m!));
                case 'key':
                  _askForKey(name);
                case 'details':
                  launchUrl(Uri.parse('${AppConfig.addonsUrl}#$id'));
                case 'remove':
                  _remove(m!);
              }
            },
            itemBuilder: (_) => [
              if (installed && running) PopupMenuItem(value: 'restart', child: Text(l10n.addonsRestart)),
              if (!covered) PopupMenuItem(value: 'key', child: Text(l10n.addonsGetKey)),
              PopupMenuItem(value: 'details', child: Text(l10n.addonsMoreDetails)),
              if (installed) PopupMenuItem(value: 'remove', child: Text(l10n.addonsRemove, style: TextStyle(color: scheme.error))),
            ],
          ),
        ]),
      ]),
    );
  }

  /// The card's switch: on starts the add-on and remembers it (starts with CrizaVoise), off stops it.
  Future<void> _toggle(AddonManifest m, bool on) async {
    setState(() => _auto[m.id] = on);
    await _host.setAutoStart(m.id, on);
    await _run(m.id, () => on ? _host.start(m) : _host.stop(m.id));
  }

  Future<void> _openWhatsAppSettings(AddonManifest m) async {
    await showDialog<void>(context: context, builder: (_) => _WhatsAppSettingsDialog(host: _host, manifest: m));
    await _refreshStatus();
  }
}

/// WhatsApp Link settings: live status, the QR code to scan, and the ways back when it misbehaves:
/// Link again (forget the saved link, new QR), Restart (keep the link), Unlink, and the log for support.
class _WhatsAppSettingsDialog extends StatefulWidget {
  final AddonHost host;
  final AddonManifest manifest;
  const _WhatsAppSettingsDialog({required this.host, required this.manifest});

  @override
  State<_WhatsAppSettingsDialog> createState() => _WhatsAppSettingsDialogState();
}

class _WhatsAppSettingsDialogState extends State<_WhatsAppSettingsDialog> {
  AddonStatus _st = AddonStatus.stopped;
  bool _busy = false;
  Timer? _poll;

  String get _id => widget.manifest.id;

  @override
  void initState() {
    super.initState();
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _refresh());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    final st = await widget.host.status(_id);
    if (mounted) setState(() => _st = st);
  }

  Future<void> _do(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.addonsStartFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
      await _refresh();
    }
  }

  Future<void> _linkAgain() async {
    final l10n = AppLocalizations.of(context)!;
    if (_st.isReady) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.addonsWaLinkAgain),
          content: Text(l10n.addonsWaLinkAgainConfirm),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.addonsWaLinkAgain)),
          ],
        ),
      );
      if (ok != true) return;
    }
    await _do(() => widget.host.relink(widget.manifest));
  }

  Future<void> _openLog() async {
    final f = File(p.join(widget.manifest.dir.path, 'data', 'addon.log'));
    if (!await f.exists()) return;
    if (Platform.isWindows) {
      await Process.run('notepad.exe', [f.path]);
    } else {
      await launchUrl(Uri.file(f.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final running = widget.host.isRunning(_id);
    final st = running ? _st : AddonStatus.stopped;
    final (String text, Color color) = switch (st.state) {
      'ready' => (l10n.addonsStateReady(st.me == null ? '' : '+${st.me}'), CrizaTokens.of(context).success),
      'qr' => (l10n.addonsStateQr, scheme.primary),
      'starting' || 'disconnected' => (l10n.addonsStateStarting, scheme.onSurfaceVariant),
      'stopped' => (l10n.addonsStateStopped, scheme.onSurfaceVariant),
      'locked' => (l10n.addonsStateLocked, scheme.error),
      _ => (l10n.addonsStateError(st.error ?? ''), scheme.error),
    };
    final starting = running && (st.state == 'starting' || st.state == 'disconnected');
    return AlertDialog(
      title: Row(children: [
        const Icon(Icons.chat_rounded, size: 20),
        const SizedBox(width: CvSpace.sm),
        Expanded(child: Text(l10n.addonsWaSettings)),
      ]),
      content: SizedBox(
        width: 440,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.circle, size: 10, color: color),
            const SizedBox(width: CvSpace.sm),
            Expanded(child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w600))),
            if (starting || _busy) const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)),
          ]),
          if (st.state == 'qr' && st.qr != null) ...[
            const SizedBox(height: CvSpace.md),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(CvRadius.md)),
                padding: const EdgeInsets.all(10),
                child: SizedBox.square(dimension: 200, child: CustomPaint(painter: _QrPainter(st.qr!))),
              ),
              const SizedBox(width: CvSpace.md),
              Expanded(child: Text(l10n.addonsScanHelp, style: const TextStyle(fontSize: 13))),
            ]),
          ],
          const SizedBox(height: CvSpace.md),
          Text(l10n.addonsWaHelp, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
        ]),
      ),
      actionsAlignment: MainAxisAlignment.spaceBetween,
      actions: [
        TextButton.icon(
          onPressed: _openLog,
          icon: const Icon(Icons.description_outlined, size: 16),
          label: Text(l10n.addonsWaLog),
        ),
        Wrap(spacing: CvSpace.xs, children: [
          if (!running)
            FilledButton(onPressed: _busy ? null : () => _do(() => widget.host.start(widget.manifest)), child: Text(l10n.addonsStart)),
          if (running)
            OutlinedButton(onPressed: _busy ? null : () => _do(() => widget.host.restart(widget.manifest)), child: Text(l10n.addonsRestart)),
          if (running && st.isReady)
            TextButton(onPressed: _busy ? null : () => _do(() => widget.host.logout(_id)), child: Text(l10n.addonsUnlink)),
          FilledButton.tonal(onPressed: _busy ? null : _linkAgain, child: Text(l10n.addonsWaLinkAgain)),
          TextButton(onPressed: () => Navigator.pop(context), child: Text(MaterialLocalizations.of(context).closeButtonLabel)),
        ]),
      ],
    );
  }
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
