import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:qr/qr.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/theme/tokens.dart';

/// Settings -> Add-ons: optional extras installed as folders under `<data folder>/addons/`, each unlocked with its
/// own licence key (e.g. WhatsApp Link). The app itself works the same without any.
class AddonsScreen extends StatefulWidget {
  const AddonsScreen({super.key});

  @override
  State<AddonsScreen> createState() => _AddonsScreenState();
}

class _AddonsScreenState extends State<AddonsScreen> {
  final _host = AddonHost.instance;
  List<AddonManifest>? _addons;
  final _status = <String, AddonStatus>{};
  final _keys = <String, TextEditingController>{};
  final _auto = <String, bool>{};
  final _busy = <String>{};
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _refreshStatus());
  }

  @override
  void dispose() {
    _poll?.cancel();
    for (final c in _keys.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final list = await _host.installed();
    for (final m in list) {
      _keys.putIfAbsent(m.id, () => TextEditingController()).text = await _host.licenseKey(m.id);
      _auto[m.id] = await _host.autoStart(m.id);
    }
    if (!mounted) return;
    setState(() => _addons = list);
    await _refreshStatus();
  }

  Future<void> _refreshStatus() async {
    final list = _addons;
    if (list == null) return;
    for (final m in list) {
      _status[m.id] = await _host.status(m.id);
    }
    if (mounted) setState(() {});
  }

  Future<void> _run(String id, Future<void> Function() action) async {
    setState(() => _busy.add(id));
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.addonsStartFailed)));
      }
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final addons = _addons;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsNavAddonsLabel)),
      body: ListView(
        padding: const EdgeInsets.all(CvSpace.lg),
        children: [
          Text(l10n.addonsIntro, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: CvSpace.md),
          Wrap(spacing: CvSpace.sm, runSpacing: CvSpace.sm, children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.folder_open_rounded, size: 18),
              label: Text(l10n.addonsOpenFolder),
              onPressed: _openFolder,
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(l10n.addonsReload),
              onPressed: _load,
            ),
            TextButton.icon(
              icon: const Icon(Icons.mail_outline_rounded, size: 18),
              label: Text(l10n.addonsGet(AppConfig.businessEmail)),
              onPressed: () => launchUrl(Uri.parse('mailto:${AppConfig.businessEmail}?subject=CrizaVoise%20add-ons')),
            ),
          ]),
          const SizedBox(height: CvSpace.lg),
          if (addons == null)
            const Center(child: CircularProgressIndicator())
          else if (addons.isEmpty)
            Text(l10n.addonsNone, style: TextStyle(color: scheme.onSurfaceVariant))
          else
            for (final m in addons) _card(context, m),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, AddonManifest m) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final st = _status[m.id] ?? AddonStatus.stopped;
    final running = _host.isRunning(m.id);
    final busy = _busy.contains(m.id);
    final stateText = switch (st.state) {
      'stopped' => l10n.addonsStateStopped,
      'locked' => l10n.addonsStateLocked,
      'starting' => l10n.addonsStateStarting,
      'qr' => l10n.addonsStateQr,
      'ready' => l10n.addonsStateReady(st.me == null ? '' : '+${st.me}'),
      'disconnected' => l10n.addonsStateStarting,
      _ => l10n.addonsStateError(st.error ?? ''),
    };
    return Card(
      margin: const EdgeInsets.only(bottom: CvSpace.md),
      child: Padding(
        padding: const EdgeInsets.all(CvSpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.extension_rounded),
              const SizedBox(width: CvSpace.sm),
              Expanded(
                child: Text('${m.name}  ${m.version}', style: Theme.of(context).textTheme.titleMedium),
              ),
              Text(stateText, style: TextStyle(color: st.isReady ? CrizaTokens.of(context).success : scheme.onSurfaceVariant)),
            ]),
            if (m.description.isNotEmpty) ...[
              const SizedBox(height: CvSpace.xs),
              Text(m.description),
            ],
            if (m.notice.isNotEmpty) ...[
              const SizedBox(height: CvSpace.sm),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline_rounded, size: 18, color: scheme.error),
                const SizedBox(width: CvSpace.xs),
                Expanded(child: Text(m.notice, style: TextStyle(color: scheme.onSurfaceVariant))),
              ]),
            ],
            const SizedBox(height: CvSpace.md),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _keys[m.id],
                  decoration: InputDecoration(labelText: l10n.addonsLicenseKey, isDense: true),
                ),
              ),
              const SizedBox(width: CvSpace.sm),
              FilledButton.tonal(
                onPressed: busy
                    ? null
                    : () => _run(m.id, () async {
                          await _host.setLicenseKey(m.id, _keys[m.id]!.text);
                          // A new key takes effect on the next start.
                          if (_host.isRunning(m.id)) {
                            await _host.stop(m.id);
                            await _host.start(m);
                          }
                        }),
                child: Text(l10n.actionSave),
              ),
            ]),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _auto[m.id] ?? false,
              title: Text(l10n.addonsAutoStart),
              onChanged: (on) async {
                setState(() => _auto[m.id] = on);
                await _host.setAutoStart(m.id, on);
              },
            ),
            Wrap(spacing: CvSpace.sm, children: [
              if (!running)
                FilledButton.icon(
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l10n.addonsStart),
                  onPressed: busy ? null : () => _run(m.id, () => _host.start(m)),
                )
              else
                OutlinedButton.icon(
                  icon: const Icon(Icons.stop_rounded),
                  label: Text(l10n.addonsStop),
                  onPressed: busy ? null : () => _run(m.id, () => _host.stop(m.id)),
                ),
              if (st.isReady)
                TextButton(
                  onPressed: busy ? null : () => _run(m.id, () => _host.logout(m.id)),
                  child: Text(l10n.addonsUnlink),
                ),
            ]),
            if (st.state == 'qr' && st.qr != null) ...[
              const SizedBox(height: CvSpace.md),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(12),
                  child: SizedBox.square(dimension: 220, child: CustomPaint(painter: _QrPainter(st.qr!))),
                ),
                const SizedBox(width: CvSpace.lg),
                Expanded(child: Text(l10n.addonsScanHelp)),
              ]),
            ],
          ],
        ),
      ),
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
