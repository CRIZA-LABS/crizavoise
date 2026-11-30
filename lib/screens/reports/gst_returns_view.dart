import 'dart:convert';
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/providers/repositories.dart';
import 'package:crizavoise/services/gst/gst_returns.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/utils/formatters.dart';

/// Reports -> GST returns: one month's GSTR-3B summary and GSTR-1 sections, worked out from the shop's invoices,
/// with an export of CSV files (GST offline tool column order) for the accountant. Nothing is filed from here.
class GstReturnsView extends ConsumerStatefulWidget {
  const GstReturnsView({super.key});

  @override
  ConsumerState<GstReturnsView> createState() => _GstReturnsViewState();
}

class _GstReturnsViewState extends ConsumerState<GstReturnsView> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month - 1); // last month: what is filed now
  GstReturns? _r;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  DateTime get _end => DateTime(_month.year, _month.month + 1);

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final invoices = await ref.read(invoiceRepositoryProvider).getInvoicesForExport(fromDate: _month, toDate: _end);
      final purchases = await ref.read(purchaseBillRepositoryProvider).getAllPurchaseBills();
      final company = await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
      final r = GstReturns.build(
          invoices: invoices, from: _month, to: _end, companyGstin: company?.gstin ?? '', purchases: purchases);
      if (mounted) setState(() => _r = r);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _shift(int months) {
    setState(() => _month = DateTime(_month.year, _month.month + months));
    _load();
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context)!;
    final r = _r;
    if (r == null) return;
    final base = await FilePicker.platform.getDirectoryPath(dialogTitle: l10n.gstExportPickFolder);
    if (base == null) return;
    final dir = Directory(p.join(base, 'GST-${DateFormat('yyyy-MM').format(_month)}'));
    await dir.create(recursive: true);
    const csv = ListToCsvConverter();
    final files = {
      'summary.csv': r.summaryCsv(),
      'b2b.csv': r.b2bCsv(),
      'b2cl.csv': r.b2clCsv(),
      'b2cs.csv': r.b2csCsv(),
      'cdnr.csv': r.notesCsv(),
      'hsn.csv': r.hsnCsv(),
      'docs.csv': r.docsCsv(),
    };
    for (final e in files.entries) {
      await File(p.join(dir.path, e.key)).writeAsString(csv.convert(e.value));
    }
    // The GSTR-1 file for the portal needs the shop's own GSTIN.
    final portalFile = GstReturns.isValidGstin(r.gstin);
    if (portalFile) {
      await File(p.join(dir.path, 'GSTR1_${r.gstin}_${r.filingPeriod}.json'))
          .writeAsString(jsonEncode(r.gstr1Json()));
      final gaps = r.portalFileGaps;
      await File(p.join(dir.path, 'HOW-TO-UPLOAD.txt')).writeAsString([
        'GSTR-1 for ${r.filingPeriod.substring(0, 2)}/${r.filingPeriod.substring(2)} made by CrizaVoise.',
        '',
        '1. Sign in at https://www.gst.gov.in and open Returns > Returns Dashboard, pick the period, then GSTR-1.',
        '2. Choose Prepare offline > Upload, and upload GSTR1_${r.gstin}_${r.filingPeriod}.json.',
        '3. Wait until the portal shows "Processed". If it shows errors, open the error report and fix those',
        '   entries on the portal, or load the CSV files in the GST Offline Tool instead.',
        '4. Check every table on the portal against your books, then preview and file as usual.',
        '',
        'Nothing is filed by uploading. You stay responsible for the figures: check them with your accountant.',
        if (gaps.isNotEmpty) ...['', 'Not in this file (add them on the portal):', for (final g in gaps) '- $g'],
      ].join('\r\n'));
    }
    if (Platform.isWindows) await Process.run('explorer', [dir.path]);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(portalFile ? l10n.gstExportDonePortal(dir.path) : l10n.gstExportDoneNoGstin(dir.path))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final r = _r;
    String money(double v) => '₹ ${AmountFormat.money(v)}';
    return ListView(
      padding: const EdgeInsets.all(CvSpace.lg),
      children: [
        Row(children: [
          Expanded(child: Text(l10n.gstReturnsTitle, style: Theme.of(context).textTheme.titleLarge)),
          IconButton(tooltip: l10n.gstPrevMonth, onPressed: () => _shift(-1), icon: const Icon(Icons.chevron_left_rounded)),
          Text(DateFormat.yMMMM(Localizations.localeOf(context).toLanguageTag()).format(_month),
              style: Theme.of(context).textTheme.titleMedium),
          IconButton(tooltip: l10n.gstNextMonth, onPressed: () => _shift(1), icon: const Icon(Icons.chevron_right_rounded)),
          const SizedBox(width: CvSpace.sm),
          FilledButton.icon(
            onPressed: r == null ? null : _export,
            icon: const Icon(Icons.download_rounded, size: 18),
            label: Text(l10n.gstExportButton),
          ),
        ]),
        const SizedBox(height: CvSpace.xs),
        Text(l10n.gstReturnsIntro, style: TextStyle(color: scheme.onSurfaceVariant)),
        const SizedBox(height: CvSpace.md),
        if (_loading) const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator())),
        if (_error != null) Text(_error!, style: TextStyle(color: scheme.error)),
        if (!_loading && r != null) ...[
          Wrap(spacing: CvSpace.md, runSpacing: CvSpace.md, children: [
            _stat(l10n.gstTaxableValue, money(r.taxable)),
            _stat('IGST', money(r.igst)),
            _stat('CGST', money(r.cgst)),
            _stat('SGST', money(r.sgst)),
            _stat(l10n.gstTotalTax, money(r.totalTax)),
            _stat(l10n.gstPurchaseTax, money(r.purchaseTax)),
          ]),
          if (r.warnings.isNotEmpty) ...[
            const SizedBox(height: CvSpace.md),
            Card(
              color: scheme.errorContainer.withValues(alpha: 0.35),
              child: Padding(
                padding: const EdgeInsets.all(CvSpace.md),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (final w in r.warnings)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(Icons.warning_amber_rounded, size: 18, color: scheme.error),
                        const SizedBox(width: CvSpace.sm),
                        Expanded(child: Text(w)),
                      ]),
                    ),
                ]),
              ),
            ),
          ],
          _section(l10n.gstB2bTitle(r.b2b.length), [l10n.gstColCustomer, 'GSTIN', l10n.gstColInvoice, l10n.gstTaxableValue, l10n.gstColTax], [
            for (final b in r.b2b) [b.name, b.gstin, b.number, money(b.taxable), money(b.tax)],
          ]),
          _section(l10n.gstB2csTitle, [l10n.gstColPlace, l10n.gstColRate, l10n.gstTaxableValue, l10n.gstColTax], [
            for (final b in r.b2cs.values)
              [b.pos.isEmpty ? '—' : '${b.pos} ${GstReturns.stateNames[b.pos] ?? ''}', '${b.rate.toStringAsFixed(b.rate % 1 == 0 ? 0 : 2)}%', money(b.taxable), money(b.tax)],
          ]),
          if (r.b2cl.isNotEmpty)
            _section(l10n.gstB2clTitle, [l10n.gstColInvoice, l10n.gstColCustomer, l10n.gstTaxableValue, l10n.gstColTax], [
              for (final b in r.b2cl) [b.number, b.name, money(b.taxable), money(b.tax)],
            ]),
          if (r.notes.isNotEmpty)
            _section(l10n.gstNotesTitle, [l10n.gstColInvoice, l10n.gstColCustomer, l10n.gstTaxableValue, l10n.gstColTax], [
              for (final n in r.notes) ['${n.type}: ${n.number}', n.name, money(n.taxable), money(n.tax)],
            ]),
          _section(l10n.gstHsnTitle, ['HSN/SAC', l10n.gstColRate, l10n.gstColQty, l10n.gstTaxableValue, l10n.gstColTax], [
            for (final h in r.hsn.values)
              [h.hsn.isEmpty ? '—' : h.hsn, '${h.rate.toStringAsFixed(h.rate % 1 == 0 ? 0 : 2)}%',
               '${AmountFormat.money(h.quantity)} ${h.unit}', money(h.taxable), money(h.igst + h.cgst + h.sgst)],
          ]),
          _section(l10n.gstDocsTitle, [l10n.gstColType, l10n.gstColFrom, l10n.gstColTo, l10n.gstColCount], [
            for (final d in r.docs.values) [d.type, d.first ?? '', d.last ?? '', '${d.count}'],
          ]),
        ],
      ],
    );
  }

  Widget _stat(String label, String value) => SizedBox(
        width: 180,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(CvSpace.md),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(height: 4),
              Text(value, style: Theme.of(context).textTheme.titleMedium),
            ]),
          ),
        ),
      );

  Widget _section(String title, List<String> head, List<List<String>> rows) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: CvSpace.lg),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(CvSpace.md),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: CvSpace.sm),
            if (rows.isEmpty)
              Text(l10n.gstNothing, style: TextStyle(color: scheme.onSurfaceVariant))
            else
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  TableRow(
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: scheme.outlineVariant))),
                    children: [
                      for (final h in head)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(h.toUpperCase(),
                              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
                        ),
                    ],
                  ),
                  for (final row in rows)
                    TableRow(children: [
                      for (final c in row)
                        Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Text(c, overflow: TextOverflow.ellipsis)),
                    ]),
                ],
              ),
          ]),
        ),
      ),
    );
  }
}
