import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

import 'package:crizavoise/backup/backup_crypto.dart';
import 'package:crizavoise/backup/backup_manager.dart';
import 'package:crizavoise/backup/google_drive.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/database/company_registry_service.dart';
import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/services/backend_services.dart';

/// Automatic online backup to the shop's own Google Drive: a clean snapshot of the open company's database,
/// encrypted on this PC with the backup password (backup_crypto.dart), uploaded to a "CrizaVoise Backups" folder,
/// keeping the newest [keep]. Restore downloads one, decrypts it and hands it to the normal restore.
class DriveBackupService {
  DriveBackupService({GoogleDriveConfig? config, GoogleDrive? drive})
      : _drive = drive ?? GoogleDrive(config ?? defaultConfig);

  static const defaultConfig =
      GoogleDriveConfig(clientId: AppConfig.googleDriveClientId, clientSecret: AppConfig.googleDriveClientSecret);
  static const folderName = 'CrizaVoise Backups';
  static const keep = 30;
  static const every = Duration(hours: 24);

  /// Off until Criza Labs' Google OAuth client is set in AppConfig.
  static bool get available => AppConfig.googleDriveClientId.isNotEmpty;

  final GoogleDrive _drive;

  Future<String?> _get(SettingKey k) => BackendServices.settings.getSetting(k);
  Future<void> _set(SettingKey k, String v) => BackendServices.settings.setSetting(k, v);

  Future<bool> get connected async => (await _get(SettingKey.driveRefreshToken) ?? '').isNotEmpty;
  Future<DateTime?> get lastBackup async => DateTime.tryParse(await _get(SettingKey.driveLastBackup) ?? '');

  /// Browser sign-in, then the password is kept on this PC so daily backups can run by themselves.
  Future<void> connect(Future<void> Function(Uri) openBrowser, String password) async {
    final token = await _drive.signIn(openBrowser);
    await _set(SettingKey.driveRefreshToken, token);
    await _set(SettingKey.driveBackupPassword, password);
  }

  Future<void> disconnect() async {
    await _set(SettingKey.driveRefreshToken, '');
    await _set(SettingKey.driveFolderId, '');
  }

  Future<void> _ready() async {
    final token = await _get(SettingKey.driveRefreshToken) ?? '';
    if (token.isEmpty) throw DriveException('signed_out');
    _drive.refreshToken = token;
  }

  Future<String> _folder() async {
    final known = await _get(SettingKey.driveFolderId);
    final id = await _drive.ensureFolder(folderName, knownId: (known ?? '').isEmpty ? null : known);
    if (id != known) await _set(SettingKey.driveFolderId, id);
    return id;
  }

  /// A consistent copy of the open database (VACUUM INTO), safe while the app keeps working.
  static Future<File> snapshot() async {
    final out = File(p.join(Directory.systemTemp.path, 'crizavoise-snapshot-${DateTime.now().microsecondsSinceEpoch}.invoicedb'));
    await (await DatabaseHelper().database).execute('VACUUM INTO ?', [out.path]);
    return out;
  }

  /// Makes one backup now; returns its file. Throws [DriveException] when offline or signed out.
  Future<DriveFile> backupNow() async {
    await _ready();
    final password = await _get(SettingKey.driveBackupPassword) ?? '';
    if (password.isEmpty) throw DriveException('signed_out');
    final companyId = await CompanyRegistryService.getActiveCompanyId() ?? defaultCompanyId;
    final companyName = await CompanyRegistryService.getActiveCompanyName();
    final snap = await snapshot();
    try {
      final sealed = await BackupCrypto.encrypt(await snap.readAsBytes(), password);
      final folder = await _folder();
      final safeName = companyName.replaceAll(RegExp(r'[^A-Za-z0-9 _-]'), '').trim();
      final file = await _drive.upload(
        folder,
        'CrizaVoise ${safeName.isEmpty ? 'backup' : safeName} ${DateFormat('yyyy-MM-dd HHmm').format(DateTime.now())}.cvbak',
        sealed,
        {'app': 'crizavoise', 'company': companyId, 'companyName': companyName, 'appVersion': AppConfig.version},
      );
      await _set(SettingKey.driveLastBackup, DateTime.now().toIso8601String());
      // Keep the newest [keep] of this company.
      final mine = (await _drive.list(folder)).where((f) => f.props['company'] == companyId).toList();
      for (final old in mine.skip(keep)) {
        await _drive.delete(old.id);
      }
      return file;
    } finally {
      if (await snap.exists()) await snap.delete();
    }
  }

  /// Daily backup while the app is open: runs when connected and the last one is older than [every]. Never throws.
  Future<bool> runIfDue() async {
    try {
      if (!available || !await connected) return false;
      final last = await lastBackup;
      if (last != null && DateTime.now().difference(last) < every) return false;
      await backupNow();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Backups in the Drive folder, newest first (all companies).
  Future<List<DriveFile>> listBackups() async {
    await _ready();
    return (await _drive.list(await _folder())).where((f) => f.props['app'] == 'crizavoise').toList();
  }

  /// Downloads and decrypts [file] to a local .invoicedb (throws BackupPasswordException on a wrong password).
  Future<File> fetch(DriveFile file, String password) async {
    await _ready();
    final clear = await BackupCrypto.decrypt(await _drive.download(file.id), password);
    final out = File(p.join(Directory.systemTemp.path, 'crizavoise-restore-${DateTime.now().microsecondsSinceEpoch}.invoicedb'));
    await out.writeAsBytes(clear, flush: true);
    return out;
  }

  /// Restores [file] over the open company with the normal restore (which keeps a safety copy first).
  Future<bool> restore(DriveFile file, String password) async {
    final local = await fetch(file, password);
    // The Drive connection lives in the database too; a restore must not bring back an older one (an older
    // folder id meant a second "CrizaVoise Backups" folder; an older password, backups nobody can open).
    final token = await _get(SettingKey.driveRefreshToken) ?? '';
    final folder = await _get(SettingKey.driveFolderId) ?? '';
    try {
      final r = await BackupManager().restoreBackup(backupPath: local.path);
      if (r.success) {
        await _set(SettingKey.driveRefreshToken, token);
        await _set(SettingKey.driveFolderId, folder);
        await _set(SettingKey.driveBackupPassword, password);
        await _set(SettingKey.driveLastBackup, DateTime.now().toIso8601String());
      }
      return r.success;
    } finally {
      if (await local.exists()) await local.delete();
    }
  }
}
