import 'package:intl/intl.dart';

import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/models/purchase_bill.dart';

/// GST return figures for one period, built from the shop's own invoices: the numbers its CA needs for GSTR-1
/// (B2B, B2C small, B2C large, credit/debit notes, HSN summary, documents issued) and the GSTR-3B summary.
///
/// Rules (kept simple and stated, so a CA can check them):
/// - Sales documents: Invoice and Receipt. Credit Note and Debit Note go to the notes sections. Quotations, drafts and
///   declined (void) documents are left out.
/// - B2B = the customer has a GSTIN. Its first two digits give the place of supply.
/// - IGST when the document is marked inter-state, otherwise CGST and SGST half each.
/// - B2C: within the shop's state -> B2C small by rate. Inter-state B2C has no place of supply in CrizaVoise (customers
///   have no state field), so those invoices are listed under warnings; an invoice over the B2C large limit
///   (₹1,00,000) goes to B2C large.
/// - Invoice-level discounts are applied after tax in CrizaVoise, so they do not change taxable value or tax here.
class GstReturns {
  GstReturns._(this.from, this.to);

  final DateTime from, to;
  final b2b = <GstB2bRow>[];
  final b2cs = <String, GstRateRow>{}; // key: place of supply | rate
  final b2cl = <GstB2bRow>[];
  final notes = <GstNoteRow>[];
  final hsn = <String, GstHsnRow>{}; // key: hsn | rate | unit
  final docs = <String, GstDocRange>{}; // key: document type
  final warnings = <String>[];
  double purchaseTaxable = 0, purchaseTax = 0;

  /// Totals of outward taxable supplies (GSTR-3B 3.1(a)), credit notes netted off.
  double taxable = 0, igst = 0, cgst = 0, sgst = 0;

  static const b2clLimit = 100000.0;

  static final _date = DateFormat('dd-MMM-yy', 'en_US');

  static GstReturns build({
    required List<Invoice> invoices,
    required DateTime from,
    required DateTime to,
    required String companyGstin,
    List<PurchaseBill> purchases = const [],
  }) {
    final r = GstReturns._(from, to);
    final homeState = stateCodeOf(companyGstin);
    if (homeState == null) r.warnings.add('Your GSTIN is missing or invalid (Settings, Company Info), so places of supply are guessed.');
    bool inPeriod(DateTime d) => !d.isBefore(from) && d.isBefore(to);

    for (final inv in invoices) {
      if (!inPeriod(inv.date) || inv.isDraft || inv.status == 'declined' || inv.status == 'void') continue;
      final isNote = inv.type == 'Credit Note' || inv.type == 'Debit Note';
      if (!isNote && inv.type != 'Invoice' && inv.type != 'Receipt') continue;

      final number = (inv.invoiceNumber ?? inv.id).toString();
      final range = r.docs.putIfAbsent(inv.type, () => GstDocRange(inv.type));
      range.add(number);

      final gstin = inv.customer.gstin.trim().toUpperCase();
      final registered = isValidGstin(gstin);
      // Unregistered and local: the shop's own state ('' when the shop's GSTIN is missing; that has its own warning).
      final pos = registered ? stateCodeOf(gstin) : (inv.isInterState ? null : (homeState ?? ''));
      final sign = inv.type == 'Credit Note' ? -1.0 : 1.0;

      // Rate-wise totals for this document.
      final byRate = <double, ({double taxable, double tax})>{};
      for (final l in inv.gstLines()) {
        final prev = byRate[l.ratePercent] ?? (taxable: 0.0, tax: 0.0);
        byRate[l.ratePercent] = (taxable: prev.taxable + l.taxable, tax: prev.tax + l.tax);
        if (l.item.product.hsncode.trim().isEmpty && l.ratePercent > 0) {
          r._warnOnce('Some items have no HSN/SAC code (for example "${l.item.product.name}"). Add it in Products.');
        }
        final key = '${l.item.product.hsncode.trim()}|${l.ratePercent}|${l.item.effectiveUnit}';
        final h = r.hsn.putIfAbsent(
            key, () => GstHsnRow(l.item.product.hsncode.trim(), l.item.product.name, l.item.effectiveUnit, l.ratePercent));
        h.add(sign * l.item.quantity, sign * l.taxable, sign * l.tax, inv.isInterState);
      }
      final invTaxable = byRate.values.fold(0.0, (s, v) => s + v.taxable);
      final invTax = byRate.values.fold(0.0, (s, v) => s + v.tax);
      r.taxable += sign * invTaxable;
      if (inv.isInterState) {
        r.igst += sign * invTax;
      } else {
        r.cgst += sign * invTax / 2;
        r.sgst += sign * invTax / 2;
      }

      if (isNote) {
        r.notes.add(GstNoteRow(inv.type, number, inv.date, gstin, inv.customer.name, pos, inv.total, byRate,
            inv.originalInvoiceNumber));
        continue;
      }
      if (registered) {
        r.b2b.add(GstB2bRow(gstin, inv.customer.name, number, inv.date, inv.total, pos, byRate));
      } else if (pos == null) {
        if (inv.total > b2clLimit) {
          r.b2cl.add(GstB2bRow('', inv.customer.name, number, inv.date, inv.total, null, byRate));
        }
        r._warnOnce('Inter-state sales to customers without GSTIN need the customer\'s state (place of supply). '
            'They are counted in the totals; add the state for your accountant.');
      } else {
        for (final e in byRate.entries) {
          final row = r.b2cs.putIfAbsent('$pos|${e.key}', () => GstRateRow(pos, e.key));
          row.taxable += e.value.taxable;
          row.tax += e.value.tax;
        }
      }
    }
    for (final b in purchases) {
      if (!inPeriod(b.billDate)) continue;
      r.purchaseTaxable += b.subtotal;
      r.purchaseTax += b.tax;
    }
    return r;
  }

  void _warnOnce(String w) {
    if (!warnings.contains(w)) warnings.add(w);
  }

  double get totalTax => igst + cgst + sgst;

  // ── CSV sections (column order of the GST offline tool's templates) ─────────────────────────────────────────────

  static String _n(double v) => v.toStringAsFixed(2);
  static String _rate(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
  static String _pos(String? code) => code == null ? '' : '$code-${stateNames[code] ?? ''}';

  List<List<String>> b2bCsv() => [
        ['GSTIN/UIN of Recipient', 'Receiver Name', 'Invoice Number', 'Invoice date', 'Invoice Value', 'Place Of Supply',
         'Reverse Charge', 'Applicable % of Tax Rate', 'Invoice Type', 'E-Commerce GSTIN', 'Rate', 'Taxable Value', 'Cess Amount'],
        for (final r in b2b)
          for (final e in r.byRate.entries)
            [r.gstin, r.name, r.number, _date.format(r.date), _n(r.value), _pos(r.pos), 'N', '', 'Regular B2B', '',
             _rate(e.key), _n(e.value.taxable), '0.00'],
      ];

  List<List<String>> b2clCsv() => [
        ['Invoice Number', 'Invoice date', 'Invoice Value', 'Place Of Supply', 'Applicable % of Tax Rate', 'Rate',
         'Taxable Value', 'Cess Amount', 'E-Commerce GSTIN'],
        for (final r in b2cl)
          for (final e in r.byRate.entries)
            [r.number, _date.format(r.date), _n(r.value), _pos(r.pos), '', _rate(e.key), _n(e.value.taxable), '0.00', ''],
      ];

  List<List<String>> b2csCsv() => [
        ['Type', 'Place Of Supply', 'Applicable % of Tax Rate', 'Rate', 'Taxable Value', 'Cess Amount', 'E-Commerce GSTIN'],
        for (final r in b2cs.values) ['OE', _pos(r.pos), '', _rate(r.rate), _n(r.taxable), '0.00', ''],
      ];

  List<List<String>> notesCsv() => [
        ['GSTIN/UIN of Recipient', 'Receiver Name', 'Note Number', 'Note Date', 'Note Type', 'Place Of Supply',
         'Reverse Charge', 'Note Supply Type', 'Note Value', 'Applicable % of Tax Rate', 'Rate', 'Taxable Value',
         'Cess Amount', 'Original Invoice'],
        for (final r in notes)
          for (final e in r.byRate.entries)
            [r.gstin, r.name, r.number, _date.format(r.date), r.type == 'Credit Note' ? 'C' : 'D', _pos(r.pos), 'N',
             'Regular B2B', _n(r.value), '', _rate(e.key), _n(e.value.taxable), '0.00', r.originalNumber ?? ''],
      ];

  List<List<String>> hsnCsv() => [
        ['HSN', 'Description', 'UQC', 'Total Quantity', 'Total Value', 'Rate', 'Taxable Value', 'Integrated Tax Amount',
         'Central Tax Amount', 'State/UT Tax Amount', 'Cess Amount'],
        for (final h in hsn.values)
          [h.hsn, h.description, uqcFor(h.unit), h.quantity.toStringAsFixed(2), _n(h.taxable + h.igst + h.cgst + h.sgst),
           _rate(h.rate), _n(h.taxable), _n(h.igst), _n(h.cgst), _n(h.sgst), '0.00'],
      ];

  List<List<String>> docsCsv() => [
        ['Nature of Document', 'Sr. No. From', 'Sr. No. To', 'Total Number', 'Cancelled'],
        for (final d in docs.values)
          [switch (d.type) {
            'Credit Note' => 'Credit Note',
            'Debit Note' => 'Debit Note',
            _ => 'Invoices for outward supply',
          }, d.first ?? '', d.last ?? '', '${d.count}', '0'],
      ];

  List<List<String>> summaryCsv() => [
        ['Section', 'Taxable Value', 'Integrated Tax', 'Central Tax', 'State/UT Tax'],
        ['GSTR-3B 3.1(a) Outward taxable supplies', _n(taxable), _n(igst), _n(cgst), _n(sgst)],
        ['Tax paid on purchases (for ITC, check supplier GSTINs)', _n(purchaseTaxable), '', '', _n(purchaseTax)],
      ];

  // ── GST facts ───────────────────────────────────────────────────────────────────────────────────────────────────

  static final _gstinPattern = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][1-9A-Z]Z[0-9A-Z]$');
  static bool isValidGstin(String g) => _gstinPattern.hasMatch(g.trim().toUpperCase());
  static String? stateCodeOf(String gstin) {
    final g = gstin.trim().toUpperCase();
    return isValidGstin(g) && stateNames.containsKey(g.substring(0, 2)) ? g.substring(0, 2) : null;
  }

  /// GST unit codes (UQC) for the units CrizaVoise offers; anything else is OTH-OTHERS.
  static String uqcFor(String unit) => switch (unit.trim().toLowerCase()) {
        'pcs' || 'piece' || 'pieces' => 'PCS-PIECES',
        'nos' || 'no' => 'NOS-NUMBERS',
        'kg' || 'kgs' => 'KGS-KILOGRAMS',
        'gm' || 'g' || 'gram' || 'grams' => 'GMS-GRAMMES',
        'qtl' => 'QTL-QUINTAL',
        'ton' || 'tonne' => 'TON-TONNES',
        'ltr' || 'l' || 'litre' || 'liter' => 'LTR-LITRES',
        'ml' => 'MLT-MILILITRE',
        'mtr' || 'm' || 'meter' || 'metre' => 'MTR-METERS',
        'cm' => 'CMS-CENTIMETERS',
        'ft' => 'OTH-OTHERS',
        'box' => 'BOX-BOX',
        'ctn' => 'CTN-CARTONS',
        'pack' || 'pkt' => 'PAC-PACKS',
        'bag' => 'BAG-BAGS',
        'btl' => 'BTL-BOTTLES',
        'can' => 'CAN-CANS',
        'drum' => 'DRM-DRUMS',
        'tube' => 'TUB-TUBES',
        'set' => 'SET-SETS',
        'pair' || 'prs' => 'PRS-PAIRS',
        'dozen' || 'doz' => 'DOZ-DOZENS',
        'roll' => 'ROL-ROLLS',
        'sqft' => 'SQF-SQUARE FEET',
        'sqm' => 'SQM-SQUARE METERS',
        _ => 'OTH-OTHERS',
      };

  static const stateNames = {
    '01': 'Jammu and Kashmir', '02': 'Himachal Pradesh', '03': 'Punjab', '04': 'Chandigarh', '05': 'Uttarakhand',
    '06': 'Haryana', '07': 'Delhi', '08': 'Rajasthan', '09': 'Uttar Pradesh', '10': 'Bihar', '11': 'Sikkim',
    '12': 'Arunachal Pradesh', '13': 'Nagaland', '14': 'Manipur', '15': 'Mizoram', '16': 'Tripura', '17': 'Meghalaya',
    '18': 'Assam', '19': 'West Bengal', '20': 'Jharkhand', '21': 'Odisha', '22': 'Chhattisgarh', '23': 'Madhya Pradesh',
    '24': 'Gujarat', '26': 'Dadra and Nagar Haveli and Daman and Diu', '27': 'Maharashtra', '29': 'Karnataka',
    '30': 'Goa', '31': 'Lakshadweep', '32': 'Kerala', '33': 'Tamil Nadu', '34': 'Puducherry',
    '35': 'Andaman and Nicobar Islands', '36': 'Telangana', '37': 'Andhra Pradesh', '38': 'Ladakh', '97': 'Other Territory',
  };
}

class GstB2bRow {
  final String gstin, name, number;
  final DateTime date;
  final double value;
  final String? pos;
  final Map<double, ({double taxable, double tax})> byRate;
  GstB2bRow(this.gstin, this.name, this.number, this.date, this.value, this.pos, this.byRate);
  double get taxable => byRate.values.fold(0.0, (s, v) => s + v.taxable);
  double get tax => byRate.values.fold(0.0, (s, v) => s + v.tax);
}

class GstNoteRow extends GstB2bRow {
  final String type;
  final String? originalNumber;
  GstNoteRow(this.type, String number, DateTime date, String gstin, String name, String? pos, double value,
      Map<double, ({double taxable, double tax})> byRate, this.originalNumber)
      : super(gstin, name, number, date, value, pos, byRate);
}

class GstRateRow {
  final String pos;
  final double rate;
  double taxable = 0, tax = 0;
  GstRateRow(this.pos, this.rate);
}

class GstHsnRow {
  final String hsn, description, unit;
  final double rate;
  double quantity = 0, taxable = 0, igst = 0, cgst = 0, sgst = 0;
  GstHsnRow(this.hsn, this.description, this.unit, this.rate);

  void add(double qty, double taxableValue, double tax, bool interState) {
    quantity += qty;
    taxable += taxableValue;
    if (interState) {
      igst += tax;
    } else {
      cgst += tax / 2;
      sgst += tax / 2;
    }
  }
}

class GstDocRange {
  final String type;
  String? first, last;
  int count = 0;
  GstDocRange(this.type);

  void add(String number) {
    count++;
    int? n(String s) => int.tryParse(s.replaceAll(RegExp(r'\D'), ''));
    if (first == null || (n(number) ?? 0) < (n(first!) ?? 0)) first = number;
    if (last == null || (n(number) ?? 0) > (n(last!) ?? 0)) last = number;
  }
}
