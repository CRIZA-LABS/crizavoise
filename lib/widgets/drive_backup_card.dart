import 'package:crizavoise/backup/backup_crypto.dart';
import 'package:crizavoise/backup/drive_backup_service.dart';
import 'package:crizavoise/backup/google_drive.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/utils/formatters.dart';
import 'package:crizavoise/widgets/restart_required_dialog.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Settings > Backup: daily encrypted backup to the shop's own Google Drive. Shown only when
/// [DriveBackupService.available] (Criza Labs' Google client is set in AppConfig).
class DriveBackupCard extends StatefulWidget {
  final DriveBackupService? service; // tests
  const DriveBackupCard({super.key, this.service});

  @override
  State<DriveBackupCard> createState() => _DriveBackupCardState();
}

class _DriveBackupCardState extends State<DriveBackupCard> {
  late final DriveBackupService _drive = widget.service ?? DriveBackupService();
  bool _connected = false;
  DateTime? _last;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final c = await _drive.connected;
    final last = await _drive.lastBackup;
    if (mounted) {
      setState(() {
        _connected = c;
        _last = last;
      });
    }
  }

  String _errorText(AppLocalizations l10n, Object e) => switch (e) {
        DriveException(code: 'offline') => l10n.driveErrorOffline,
        DriveException(code: 'cancelled') => l10n.driveErrorCancelled,
        DriveException(code: 'signed_out') => l10n.driveErrorSignedOut,
        BackupPasswordException() => l10n.driveErrorPassword,
        _ => l10n.driveErrorFailed,
      };

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(AppLocalizations.of(context)!, e));
    } finally {
      if (mounted) setState(() => _busy = false);
      await _refresh();
    }
  }

  Future<String?> _askPassword({required bool confirm}) async {
    final l10n = AppLocalizations.of(context)!;
    final a = TextEditingController(), b = TextEditingController();
    String? problem;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(confirm ? l10n.drivePasswordNewTitle : l10n.drivePasswordTitle),
          content: SizedBox(
            width: 380,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(confirm ? l10n.drivePasswordNewHelp : l10n.drivePasswordHelp),
              const SizedBox(height: CvSpace.md),
              TextField(controller: a, obscureText: true, autofocus: true, decoration: InputDecoration(labelText: l10n.drivePasswordLabel)),
              if (confirm) ...[
                const SizedBox(height: CvSpace.sm),
                TextField(controller: b, obscureText: true, decoration: InputDecoration(labelText: l10n.drivePasswordAgain)),
              ],
              if (problem != null) ...[
                const SizedBox(height: CvSpace.sm),
                Text(problem!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
              ],
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
            FilledButton(
              onPressed: () {
                if (a.text.length < 8) return set(() => problem = l10n.drivePasswordShort);
                if (confirm && a.text != b.text) return set(() => problem = l10n.drivePasswordMismatch);
                Navigator.pop(ctx, true);
              },
              child: Text(l10n.actionContinue),
            ),
          ],
        ),
      ),
    );
    return ok == true ? a.text : null;
  }

  Future<void> _connect() async {
    final password = await _askPassword(confirm: true);
    if (password == null) return;
    await _run(() async {
      await _drive.connect((uri) async {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }, password);
      await _drive.backupNow();
    });
  }

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context)!;
    List<DriveFile> files = const [];
    await _run(() async => files = await _drive.listBackups());
    if (!mounted || _error != null) return;
    if (files.isEmpty) {
      setState(() => _error = l10n.driveNoBackups);
      return;
    }
    final pick = await showDialog<DriveFile>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.driveRestoreTitle),
        children: [
          for (final f in files.take(30))
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, f),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.cloud_download_outlined),
                title: Text(AppFormatters.formatShortDate(f.created.toLocal(), pattern: 'dd/MM/yyyy HH:mm')),
                subtitle: Text([f.props['companyName'] ?? '', '${(f.size / 1024).ceil()} KB'].where((s) => s.isNotEmpty).join(' · ')),
              ),
            ),
        ],
      ),
    );
    if (pick == null || !mounted) return;
    final password = await _askPassword(confirm: false);
    if (password == null || !mounted) return;
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.driveRestoreTitle),
        content: Text(l10n.driveRestoreWarning),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.driveRestoreButton)),
        ],
      ),
    );
    if (sure != true) return;
    var done = false;
    await _run(() async => done = await _drive.restore(pick, password));
    if (done && mounted) {
      showRestartRequiredDialog(context, title: l10n.backupRestoreSuccessTitle, body: l10n.backupRestoreSuccessBody);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(CvSpace.lg),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.add_to_drive_rounded, color: scheme.primary),
            const SizedBox(width: CvSpace.sm),
            Expanded(child: Text(l10n.driveTitle, style: Theme.of(context).textTheme.titleMedium)),
            if (_connected)
              Text(
                _last == null ? l10n.driveNoBackupYet : l10n.driveLastBackup(AppFormatters.formatShortDate(_last!.toLocal(), pattern: 'dd/MM/yyyy HH:mm')),
                style: TextStyle(color: CrizaTokens.of(context).success),
              ),
          ]),
          const SizedBox(height: CvSpace.xs),
          Text(l10n.driveIntro, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: CvSpace.md),
          if (_busy) const LinearProgressIndicator(),
          if (_error != null) Text(_error!, style: TextStyle(color: scheme.error)),
          const SizedBox(height: CvSpace.sm),
          Wrap(spacing: CvSpace.sm, runSpacing: CvSpace.sm, children: [
            if (!_connected)
              FilledButton.icon(
                onPressed: _busy ? null : _connect,
                icon: const Icon(Icons.link_rounded, size: 18),
                label: Text(l10n.driveConnect),
              ),
            if (_connected) ...[
              FilledButton.icon(
                onPressed: _busy ? null : () => _run(() async => await _drive.backupNow()),
                icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                label: Text(l10n.driveBackupNow),
              ),
              OutlinedButton.icon(
                onPressed: _busy ? null : _restore,
                icon: const Icon(Icons.restore_rounded, size: 18),
                label: Text(l10n.driveRestoreButton),
              ),
              TextButton(
                onPressed: _busy ? null : () => _run(_drive.disconnect),
                child: Text(l10n.driveDisconnect),
              ),
            ],
          ]),
        ]),
      ),
    );
  }
}
