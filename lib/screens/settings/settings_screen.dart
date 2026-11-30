import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/common/constants.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/providers/app_config_provider.dart';
import 'package:crizavoise/providers/repositories.dart';
import 'package:crizavoise/screens/settings/accessibility_screen.dart';
import 'package:crizavoise/screens/settings/backup_management_screen.dart';
// import 'package:crizavoise/screens/settings/invoice_settings_screen.dart';
import 'package:crizavoise/screens/settings/invoice_settings_screen_v2.dart';
// import 'package:crizavoise/screens/settings/pdf_settings_screen.dart';
import 'package:crizavoise/screens/settings/pdf_settings_screen_v2.dart';
import 'package:crizavoise/screens/settings/product_columns_settings_screen.dart';
import 'package:crizavoise/screens/settings/app_info_screen.dart';
import 'package:crizavoise/screens/settings/license_screen.dart';
import 'package:crizavoise/screens/settings/company_info_screen.dart';
import 'package:crizavoise/screens/settings/company_management_screen.dart';
import 'package:crizavoise/screens/settings/customization_screen.dart';
// import 'package:crizavoise/screens/settings/user_management_screen.dart';
import 'package:crizavoise/screens/settings/user_management_screen_v2.dart';
import 'package:crizavoise/models/user.dart';
import 'package:crizavoise/services/update_service.dart';
import 'package:crizavoise/theme/swatch.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  final User currentUser;
  // Bump this (e.g. a counter) each time the caller wants to force-navigate
  // to the Accessibility tab, even if this screen is already mounted.
  final Object? openAccessibilityToken;
  // Same, for the About (app info) section.
  final Object? openAboutToken;
  const SettingsScreen(
      {super.key,
      required this.currentUser,
      this.openAccessibilityToken,
      this.openAboutToken});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  // Canonical content ids, independent of rail position (which shifts
  // depending on edition/extra-tab). Used as the switch keys in
  // _buildContent; _railOrder below maps a rail position to one of these.
  static const _idCompanyInfo = 0;
  static const _idBackup = 1;
  static const _idUsers = 2;
  static const _idPdf = 3;
  static const _idInvoice = 4;
  static const _idSoftwareInfo = 5;
  static const _idCustomize = 6;
  static const _idExtra = 7;
  static const _idProductColumns = 8;
  static const _idAccessibility = 9;
  static const _idCompanies = 10;
  static const _idLicense = 11;

  int _selectedIndex = 0;
  int? _highlightCustomIndex;
  Object? _handledAccessibilityToken;
  Object? _handledAboutToken;

  // Update check state — shared between the NavigationRail badge and
  // AppInfoScreen, so it lives here rather than duplicated in both.
  UpdateInfo? _updateInfo;
  bool _isCheckingUpdate = false;
  bool _updateCheckFailed = false;

  @override
  void initState() {
    super.initState();
    // Company Info is the default landing tab; Companies (rail position 0
    // on offline editions) is opened explicitly, not landed on by default.
    _selectedIndex =
        _railOrder(ref.read(appEditionConfigProvider)).indexOf(_idCompanyInfo);
    if (ref.read(appEditionConfigProvider).enableUpdateCheck) {
      _loadCachedUpdateInfo();
    }
    _maybeJumpToAccessibility();
    _maybeJumpToAbout();
  }

  @override
  void didUpdateWidget(covariant SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.openAccessibilityToken != oldWidget.openAccessibilityToken) {
      setState(_maybeJumpToAccessibility);
    }
    if (widget.openAboutToken != oldWidget.openAboutToken) {
      setState(_maybeJumpToAbout);
    }
  }

  void _maybeJumpToAbout() {
    if (widget.openAboutToken == null ||
        widget.openAboutToken == _handledAboutToken) {
      return;
    }
    _handledAboutToken = widget.openAboutToken;
    _selectedIndex =
        _railOrder(ref.read(appEditionConfigProvider)).indexOf(_idSoftwareInfo);
  }

  // Content ids in rail-position order — must mirror NavigationRail's
  // `destinations` list in build() exactly, entry for entry, so a raw
  // _selectedIndex can be mapped back to a canonical content id (and vice
  // versa) with no hand-derived offset arithmetic to keep in sync.
  List<int> _railOrder(AppEditionConfig cfg) {
    final hasExtraTab = cfg.extraSettingsTab != null;
    // Grouped as shown in the settings list (see _groupOf). Add-ons moved to
    // the main sidebar (More) on 2026-11-30.
    return [
      _idCompanyInfo,
      if (!cfg.isCloud) _idCompanies,
      if (hasExtraTab) _idExtra,
      if (!cfg.isCloud) _idUsers,
      _idInvoice,
      _idPdf,
      _idProductColumns,
      _idCustomize,
      if (!cfg.isCloud) _idBackup,
      _idAccessibility,
      if (!cfg.isCloud && AppConfig.licensingEnabled) _idLicense,
      _idSoftwareInfo,
    ];
  }

  int _groupOf(int id) => switch (id) {
        _idCompanyInfo || _idCompanies || _idExtra || _idUsers => 0,
        _idInvoice || _idPdf || _idProductColumns || _idCustomize => 1,
        _ => 2,
      };

  (IconData, String) _entry(
          int id, AppEditionConfig cfg, AppLocalizations l10n) =>
      switch (id) {
        _idCompanies => (
            Icons.corporate_fare_rounded,
            l10n.settingsNavCompaniesLabel
          ),
        _idCompanyInfo => (
            Icons.business_rounded,
            l10n.settingsNavCompanyInfoLabel
          ),
        _idExtra => (
            cfg.extraSettingsTabIcon ?? Icons.group_rounded,
            cfg.extraSettingsTabLabel ?? l10n.settingsNavTeamLabel
          ),
        _idBackup => (Icons.backup_outlined, l10n.settingsNavBackupLabel),
        _idUsers => (Icons.people_outline_rounded, l10n.settingsNavUsersLabel),
        _idPdf => (Icons.picture_as_pdf_outlined, l10n.pdfSettingsTitle),
        _idInvoice => (
            Icons.receipt_long_outlined,
            l10n.invoiceSettingsAppBarTitle
          ),
        _idProductColumns => (
            Icons.view_column_outlined,
            l10n.settingsNavProductDetailsLabel
          ),
        _idCustomize => (Icons.tune_rounded, l10n.settingsNavCustomizeLabel),
        _idAccessibility => (
            Icons.accessibility_new_rounded,
            l10n.settingsNavAccessibilityLabel
          ),
        _idLicense => (Icons.workspace_premium_outlined, l10n.licenseTitle),
        _ => (Icons.info_outline_rounded, l10n.settingsNavSoftwareInfoLabel),
      };

  // Rail position of the Accessibility tab — mirrors the layout built in
  // NavigationRail's `destinations` / _buildContent's index math below.
  void _maybeJumpToAccessibility() {
    if (widget.openAccessibilityToken == null ||
        widget.openAccessibilityToken == _handledAccessibilityToken) {
      return;
    }
    _handledAccessibilityToken = widget.openAccessibilityToken;
    final cfg = ref.read(appEditionConfigProvider);
    _selectedIndex = _railOrder(cfg).indexOf(_idAccessibility);
  }

  Future<void> _loadCachedUpdateInfo() async {
    final cached = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.lastKnownLatestVersion);
    if (cached != null && cached.isNotEmpty && mounted) {
      setState(() {
        _updateInfo = UpdateInfo(
            latestVersion: cached,
            currentVersion: ref.read(appEditionConfigProvider).version);
      });
    }
  }

  Future<void> _checkForUpdatesNow() async {
    if (_isCheckingUpdate) return;
    setState(() {
      _isCheckingUpdate = true;
      _updateCheckFailed = false;
    });
    final info = await UpdateService.checkForUpdate(force: true);
    if (!mounted) return;
    setState(() {
      _isCheckingUpdate = false;
      if (info != null) {
        _updateInfo = info;
        _updateCheckFailed = false;
      } else {
        _updateCheckFailed = true;
      }
    });
  }

  Widget _buildAppInfoScreen() {
    return AppInfoScreen(
      updateInfo: _updateInfo,
      isCheckingUpdate: _isCheckingUpdate,
      updateCheckFailed: _updateCheckFailed,
      onCheckForUpdates: _checkForUpdatesNow,
    );
  }

  Widget _buildDummySection(String title) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor ??
            Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add_circle_outline,
                  size: 64, color: CvSwatch.neutral),
              AppSpacing.hMedium,
              Text(
                  AppLocalizations.of(context)!
                      .settingsOptionsComingSoonMessage,
                  style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(AppEditionConfig cfg) {
    final railOrder = _railOrder(cfg);
    final int idx =
        _selectedIndex < railOrder.length ? railOrder[_selectedIndex] : -1;
    final int customizeIndex = railOrder.indexOf(_idCustomize);

    switch (idx) {
      case _idCompanyInfo:
        return const CompanyInfoScreen();
      case _idBackup:
        return BackupManagementScreen();
      case _idUsers:
        return UserManagementScreenV2(
          currentUser: widget.currentUser,
        );
      case _idExtra:
        return cfg.extraSettingsTab!(context);
      case _idPdf:
        return PdfSettingsScreenV2(
          onNavigateToCustomization: () {
            setState(() {
              _selectedIndex = customizeIndex;
              _highlightCustomIndex = 0;
            });
          },
        );
      case _idInvoice:
        return InvoiceSettingsScreenV2(
          onNavigateToCustomization: () {
            setState(() {
              _selectedIndex = customizeIndex;
              _highlightCustomIndex = 1;
            });
          },
        );
      case _idSoftwareInfo:
        return _buildAppInfoScreen();
      case _idCustomize:
        return CustomizationScreen(highlightIndex: _highlightCustomIndex);
      case _idProductColumns:
        return const ProductColumnsSettingsScreen();
      case _idAccessibility:
        return const AccessibilityScreen();
      case _idLicense:
        return const LicenseScreen();
      case _idCompanies:
        return CompanyManagementScreen(currentUser: widget.currentUser);
      default:
        return _buildDummySection(
            AppLocalizations.of(context)!.invoiceSettingsAppBarTitle);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = ref.watch(appEditionConfigProvider);
    if (!widget.currentUser.isAdmin()) {
      return _buildAppInfoScreen();
    }
    final l10n = AppLocalizations.of(context)!;

    final order = _railOrder(cfg);
    final scheme = Theme.of(context).colorScheme;
    final groupTitles = [
      l10n.settingsGroupBusiness,
      l10n.settingsGroupBilling,
      l10n.settingsGroupApp,
    ];
    final items = <Widget>[];
    var lastGroup = -1;
    for (var i = 0; i < order.length; i++) {
      final id = order[i];
      final g = _groupOf(id);
      if (g != lastGroup) {
        lastGroup = g;
        items.add(Padding(
          padding: EdgeInsets.fromLTRB(14, items.isEmpty ? 4 : 16, 14, 6),
          child: Text(groupTitles[g].toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant, letterSpacing: 0.6)),
        ));
      }
      final (icon, label) = _entry(id, cfg, l10n);
      final selected = i == _selectedIndex;
      final dot = id == _idSoftwareInfo &&
          cfg.enableUpdateCheck &&
          _updateInfo?.hasUpdate == true;
      items.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
        child: Material(
          color: selected
              ? scheme.primary.withValues(alpha: 0.10)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(CvRadius.control),
          child: InkWell(
            borderRadius: BorderRadius.circular(CvRadius.control),
            onTap: () => setState(() => _selectedIndex = i),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(children: [
                Icon(icon,
                    size: 20,
                    color: selected ? scheme.primary : scheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: selected ? scheme.primary : scheme.onSurface,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w500)),
                ),
                if (dot)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                        color: CvSwatch.warning, shape: BoxShape.circle),
                  ),
              ]),
            ),
          ),
        ),
      ));
    }

    return Scaffold(
      body: Row(
        children: [
          // Scrolls, so every section stays reachable on short windows
          // (the old rail cut off Add-ons and About below ~700 px).
          Container(
            width: 216,
            color: scheme.surfaceContainerLow,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: items,
            ),
          ),
          Expanded(child: _buildContent(cfg)),
        ],
      ),
    );
  }
}
