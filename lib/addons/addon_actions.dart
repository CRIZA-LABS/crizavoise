import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import 'package:crizavoise/addons/addon_host.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/services/backend_services.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/widgets/pdf_bytes_viewer.dart';

/// One setting an add-on action asks for (addon.json `actions[].options[]`).
class AddonOption {
  final String key, label, type; // type: choice | number | bool
  final List<({String value, String label})> choices;
  final Object? defaultValue;
  final num? min, max;

  AddonOption(this.key, this.label, this.type, this.choices, this.defaultValue, this.min, this.max);

  static AddonOption? fromJson(Object? j) {
    if (j is! Map) return null;
    final key = j['key'], label = j['label'], type = j['type'];
    if (key is! String || label is! String || type is! String) return null;
    final choices = [
      for (final c in (j['choices'] as List? ?? const []))
        if (c is Map && c['value'] is String) (value: c['value'] as String, label: (c['label'] ?? c['value']).toString()),
    ];
    return AddonOption(key, label, type, choices, j['default'], j['min'] as num?, j['max'] as num?);
  }
}

/// Something an add-on can do from a screen, e.g. "Print barcode labels" on Products (addon.json `actions[]`).
/// The add-on gets the chosen records and options and answers with a PDF (add-on protocol v1, POST
/// `/v1/actions/<id>`).
class AddonAction {
  final AddonManifest addon;
  final String id, label, on;
  final List<AddonOption> options;
  AddonAction(this.addon, this.id, this.label, this.on, this.options);

  static List<AddonAction> of(AddonManifest m) => [
        for (final a in m.actions)
          if (a is Map && a['id'] is String && a['label'] is String && a['on'] is String)
            AddonAction(m, a['id'] as String, a['label'] as String, a['on'] as String,
                [for (final o in (a['options'] as List? ?? const [])) AddonOption.fromJson(o)].whereType<AddonOption>().toList()),
      ];
}

/// Actions of installed add-ons for a screen ("products").
Future<List<AddonAction>> addonActionsFor(String on) async {
  try {
    return [for (final m in await AddonHost.instance.installed()) ...AddonAction.of(m).where((a) => a.on == on)];
  } catch (_) {
    return const [];
  }
}

Map<String, Object?> productForAddon(Product p) => {
      'id': p.id,
      'name': p.name,
      'alias': p.aliasName,
      'price': p.price,
      'unit': p.unit,
      'barcode': p.barcode,
      'quickCode': p.quickCode,
      'hsn': p.hsncode,
      'stock': p.unlimitedStock ? null : p.stock,
      'type': p.type,
    };

/// Toolbar button on the Products screen: shows the actions of installed add-ons; hidden when there are none.
class ProductAddonActionsButton extends StatefulWidget {
  final Future<List<Product>> Function() loadProducts;
  const ProductAddonActionsButton({super.key, required this.loadProducts});

  @override
  State<ProductAddonActionsButton> createState() => _ProductAddonActionsButtonState();
}

class _ProductAddonActionsButtonState extends State<ProductAddonActionsButton> {
  List<AddonAction> _actions = const [];

  @override
  void initState() {
    super.initState();
    addonActionsFor('products').then((a) {
      if (mounted) setState(() => _actions = a);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_actions.isEmpty) return const SizedBox.shrink();
    if (_actions.length == 1) {
      final a = _actions.single;
      return OutlinedButton.icon(
        onPressed: () => _open(a),
        icon: const Icon(Icons.extension_outlined, size: 16),
        label: Text(a.label),
      );
    }
    return PopupMenuButton<AddonAction>(
      tooltip: AppLocalizations.of(context)!.settingsNavAddonsLabel,
      onSelected: _open,
      itemBuilder: (_) => [for (final a in _actions) PopupMenuItem(value: a, child: Text(a.label))],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.extension_outlined, size: 16),
          const SizedBox(width: 6),
          Text(AppLocalizations.of(context)!.settingsNavAddonsLabel),
        ]),
      ),
    );
  }

  Future<void> _open(AddonAction a) async {
    final products = await widget.loadProducts();
    if (!mounted) return;
    await showDialog<void>(context: context, builder: (_) => _ProductActionDialog(action: a, products: products));
  }
}

class _ProductActionDialog extends StatefulWidget {
  final AddonAction action;
  final List<Product> products;
  const _ProductActionDialog({required this.action, required this.products});

  @override
  State<_ProductActionDialog> createState() => _ProductActionDialogState();
}

class _ProductActionDialogState extends State<_ProductActionDialog> {
  final _selected = <String>{};
  final _values = <String, Object?>{};
  String _query = '';
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final o in widget.action.options) {
      _values[o.key] = o.defaultValue ?? (o.type == 'choice' && o.choices.isNotEmpty ? o.choices.first.value : null);
    }
  }

  List<Product> get _shown {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widget.products;
    return widget.products
        .where((p) => [p.name, p.aliasName ?? '', p.barcode ?? '', p.quickCode ?? ''].join(' ').toLowerCase().contains(q))
        .toList();
  }

  Future<void> _run() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final host = AddonHost.instance;
      if (!host.isRunning(widget.action.addon.id)) await host.start(widget.action.addon);
      final company = await BackendServices.companyInfo.getCompanyInfo();
      final currency = (await BackendServices.settings.getCurrency()).symbol;
      final items = [
        for (final p in widget.products)
          if (_selected.contains(p.id)) productForAddon(p),
      ];
      final result = await host.runAction(widget.action.addon.id, widget.action.id, {
        'items': items,
        'options': _values,
        'currency': currency,
        'company': company?.name ?? '',
      });
      if (!mounted) return;
      if (result.pdf == null) {
        setState(() {
          _busy = false;
          _error = result.error == 'locked' ? l10n.addonsStateLocked : l10n.addonsActionFailed(result.error ?? '');
        });
        return;
      }
      Navigator.pop(context);
      await showAddonPdf(context, widget.action.label, result.pdf!);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l10n.addonsStartFailed;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final shown = _shown;
    final allShownSelected = shown.isNotEmpty && shown.every((p) => _selected.contains(p.id));
    return AlertDialog(
      title: Text(widget.action.label),
      content: SizedBox(
        width: 560,
        height: 520,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search, size: 18), hintText: l10n.addonsSearchProducts, isDense: true),
            onChanged: (v) => setState(() => _query = v),
          ),
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: allShownSelected,
            title: Text(l10n.addonsSelectAll(_selected.length)),
            onChanged: (on) => setState(() {
              for (final p in shown) {
                on == true ? _selected.add(p.id) : _selected.remove(p.id);
              }
            }),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: shown.length,
              itemBuilder: (_, i) {
                final p = shown[i];
                final code = p.barcode ?? p.quickCode;
                return CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _selected.contains(p.id),
                  title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: code == null ? null : Text(code),
                  onChanged: (on) => setState(() => on == true ? _selected.add(p.id) : _selected.remove(p.id)),
                );
              },
            ),
          ),
          const Divider(height: 1),
          const SizedBox(height: CvSpace.sm),
          Wrap(spacing: CvSpace.md, runSpacing: CvSpace.sm, children: [
            for (final o in widget.action.options) SizedBox(width: 260, child: _optionField(o)),
          ]),
          if (_error != null) ...[
            const SizedBox(height: CvSpace.sm),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ]),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l10n.actionCancel)),
        FilledButton.icon(
          onPressed: _busy || _selected.isEmpty ? null : _run,
          icon: _busy
              ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.picture_as_pdf_outlined, size: 18),
          label: Text(l10n.addonsCreate),
        ),
      ],
    );
  }

  Widget _optionField(AddonOption o) {
    switch (o.type) {
      case 'choice':
        return DropdownButtonFormField<String>(
          initialValue: _values[o.key] as String?,
          isExpanded: true,
          decoration: InputDecoration(labelText: o.label, isDense: true),
          items: [for (final c in o.choices) DropdownMenuItem(value: c.value, child: Text(c.label, overflow: TextOverflow.ellipsis))],
          onChanged: (v) => setState(() => _values[o.key] = v),
        );
      case 'bool':
        return SwitchListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          title: Text(o.label),
          value: _values[o.key] == true,
          onChanged: (v) => setState(() => _values[o.key] = v),
        );
      default: // number
        return TextFormField(
          initialValue: '${_values[o.key] ?? ''}',
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: o.label, isDense: true),
          onChanged: (v) {
            final n = num.tryParse(v);
            if (n == null) return;
            final lo = o.min, hi = o.max;
            _values[o.key] = (lo != null && n < lo) ? lo : (hi != null && n > hi) ? hi : n;
          },
        );
    }
  }
}

/// Shows a PDF made by an add-on, with Print and Save.
Future<void> showAddonPdf(BuildContext context, String title, Uint8List pdf) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      child: SizedBox(
        width: (MediaQuery.sizeOf(ctx).width * 0.8).clamp(320.0, 980.0),
        height: (MediaQuery.sizeOf(ctx).height * 0.9).clamp(420.0, 1100.0),
        child: Column(children: [
          AppBar(
            automaticallyImplyLeading: false,
            title: Text(title),
            actions: [
              IconButton(
                icon: const Icon(Icons.print_outlined),
                tooltip: l10n.actionPrint,
                onPressed: () => Printing.layoutPdf(onLayout: (_) async => pdf, name: title),
              ),
              IconButton(
                icon: const Icon(Icons.download_outlined),
                tooltip: l10n.actionSave,
                onPressed: () async {
                  final path = await FilePicker.platform.saveFile(
                      fileName: '${title.replaceAll(RegExp(r'[^A-Za-z0-9 _-]'), '')}.pdf',
                      type: FileType.custom,
                      allowedExtensions: const ['pdf']);
                  if (path != null) await File(path).writeAsBytes(pdf);
                },
              ),
              IconButton(icon: const Icon(Icons.close), tooltip: l10n.actionClose, onPressed: () => Navigator.pop(ctx)),
            ],
          ),
          Expanded(child: PdfBytesViewer(pdf)),
        ]),
      ),
    ),
  );
}

/// Result of an add-on action: the PDF, or an error code.
class AddonActionResult {
  final Uint8List? pdf;
  final String? error;
  const AddonActionResult({this.pdf, this.error});

  static AddonActionResult fromBody(String body) {
    try {
      final j = jsonDecode(body) as Map<String, dynamic>;
      if (j['ok'] == true && j['pdf'] is String) return AddonActionResult(pdf: base64Decode(j['pdf'] as String));
      return AddonActionResult(error: j['error'] as String? ?? 'failed');
    } catch (_) {
      return const AddonActionResult(error: 'failed');
    }
  }
}
