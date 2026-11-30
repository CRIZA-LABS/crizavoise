// GST returns: every figure here is worked out by hand from the invoices below.
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/models/customer.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/models/invoice_item.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/services/gst/gst_returns.dart';

const shopGstin = '24AAACA1234A1Z5'; // Gujarat
final nov = DateTime(2026, 11, 1), dec = DateTime(2026, 12, 1);

Customer cust(String name, [String gstin = '']) =>
    Customer(id: name, name: name, email: '', phone: '', address: '', gstin: gstin);

InvoiceItem line(String name, double price, int rate, {double qty = 1, String hsn = '8467', bool incl = false, String unit = 'pcs'}) =>
    InvoiceItem(
      product: Product(id: name, name: name, description: '', price: price, stock: 99, hsncode: hsn, tax_rate: rate, unit: unit, priceIncludesTax: incl),
      quantity: qty,
    );

Invoice inv(String no, Customer c, List<InvoiceItem> items,
        {String type = 'Invoice', bool inter = false, DateTime? date, bool draft = false, String? status, TaxMode mode = TaxMode.perItem, double globalRate = 0}) =>
    Invoice(
      id: no,
      invoiceNumber: no,
      customer: c,
      items: items,
      date: date ?? DateTime(2026, 11, 15),
      type: type,
      taxMode: mode,
      taxRate: globalRate,
      isInterState: inter,
      isDraft: draft,
      status: status,
    );

void main() {
  setUpAll(() => initializeDateFormatting('en_US'));

  final invoices = [
    inv('101', cust('Patel Traders', '24AAACP1234B1Z1'), [line('Drill', 1000, 18)]), // B2B, Gujarat: CGST 90 + SGST 90
    inv('102', cust('Mumbai Tools', '27AAACM9876C1Z2'), [line('Grinder', 500, 12, hsn: '8467')], inter: true), // B2B, Maharashtra: IGST 60
    inv('103', cust('Walk-in'), [line('Gloves', 100, 5, qty: 2, hsn: '6116', unit: 'pair')]), // B2C small, Gujarat: 200 @5%
    inv('104', cust('Big Buyer'), [line('Lathe', 150000, 18, hsn: '8458')], inter: true), // B2C large, no state: IGST 27,000
    inv('105', cust('Walk-in'), [line('Tape', 118, 18, hsn: '3919', incl: true)]), // price includes tax: taxable 100, tax 18
    inv('106', cust('Walk-in'), [line('Bolts', 50, 0, qty: 4, hsn: '7318')], mode: TaxMode.global, globalRate: 0.18), // whole-bill 18%
    inv('CN1', cust('Patel Traders', '24AAACP1234B1Z1'), [line('Drill', 100, 18)], type: 'Credit Note'), // -100, tax -18
    // Not counted:
    inv('107', cust('Walk-in'), [line('Drill', 999, 18)], draft: true),
    inv('108', cust('Walk-in'), [line('Drill', 999, 18)], status: 'declined'),
    inv('Q1', cust('Walk-in'), [line('Drill', 999, 18)], type: 'Quotation'),
    inv('109', cust('Walk-in'), [line('Drill', 999, 18)], date: DateTime(2026, 12, 2)),
  ];
  final r = GstReturns.build(invoices: invoices, from: nov, to: dec, companyGstin: shopGstin);

  test('GSTR-3B outward supplies: taxable value and tax, credit note netted', () {
    // taxable: 1000 + 500 + 200 + 150000 + 100 + 200 - 100 = 151900
    expect(r.taxable, closeTo(151900, 0.001));
    expect(r.igst, closeTo(60 + 27000, 0.001));
    // CGST/SGST: (180 + 10 + 18 + 36 - 18) / 2 = 113 each
    expect(r.cgst, closeTo(113, 0.001));
    expect(r.sgst, closeTo(113, 0.001));
  });

  test('B2B uses the place of supply from the GSTIN', () {
    expect(r.b2b.map((b) => b.number), ['101', '102']);
    expect(r.b2b[1].pos, '27');
    expect(r.b2bCsv()[2], ['27AAACM9876C1Z2', 'Mumbai Tools', '102', '15-Nov-26', '560.00', '27-Maharashtra', 'N', '',
        'Regular B2B', '', '12', '500.00', '0.00']);
  });

  test('B2C small within the state, by rate; large inter-state invoice in B2C large with a warning', () {
    final rates = {for (final b in r.b2cs.values) b.rate: b.taxable};
    expect(rates, {5.0: 200.0, 18.0: 300.0}); // gloves; tape 100 + bolts 200
    expect(r.b2cs.values.every((b) => b.pos == '24'), isTrue);
    expect(r.b2cl.single.number, '104');
    expect(r.warnings.any((w) => w.contains('Inter-state sales')), isTrue);
  });

  test('credit notes, HSN summary and documents issued', () {
    expect(r.notes.single.number, 'CN1');
    final drill = r.hsn.values.firstWhere((h) => h.hsn == '8467' && h.rate == 18);
    expect([drill.quantity, drill.taxable, drill.cgst], [0.0, 900.0, 81.0]); // 1 sold, 1 returned at 100
    final gloves = r.hsnCsv().firstWhere((row) => row[0] == '6116');
    expect(gloves.sublist(2, 7), ['PRS-PAIRS', '2.00', '210.00', '5', '200.00']);
    final invoicesDoc = r.docs['Invoice']!;
    expect([invoicesDoc.first, invoicesDoc.last, invoicesDoc.count], ['101', '106', 6]);
  });

  test('GSTIN checks and units', () {
    expect(GstReturns.isValidGstin('24AAACP1234B1Z1'), isTrue);
    expect(GstReturns.isValidGstin('24AAACP1234B1X1'), isFalse);
    expect(GstReturns.stateCodeOf('33AAACT1111C1Z9'), '33');
    expect(GstReturns.uqcFor('KG'), 'KGS-KILOGRAMS');
    expect(GstReturns.uqcFor('weird'), 'OTH-OTHERS');
  });

  test('no shop GSTIN: local sales stay B2C small, only the GSTIN warning', () {
    final x = GstReturns.build(
        invoices: [inv('201', cust('Walk-in'), [line('Gloves', 100, 5)])], from: nov, to: dec, companyGstin: '');
    expect(x.b2cs.values.single.taxable, 100);
    expect(x.warnings.length, 1);
    expect(x.warnings.single, contains('GSTIN is missing'));
  });

  test('GSTR-1 file for the portal: sections, tax split, dates, period', () {
    final j = r.gstr1Json();
    expect(j['gstin'], shopGstin);
    expect(j['fp'], '112026');
    final b2b = (j['b2b'] as List).cast<Map>();
    expect(b2b.map((c) => c['ctin']), ['24AAACP1234B1Z1', '27AAACM9876C1Z2']);
    final local = (b2b[0]['inv'] as List).single as Map;
    expect(local['inum'], '101');
    expect(local['idt'], '15-11-2026');
    expect(local['pos'], '24');
    expect(((local['itms'] as List).single as Map)['itm_det'],
        {'txval': 1000.0, 'rt': 18, 'iamt': 0, 'camt': 90.0, 'samt': 90.0, 'csamt': 0});
    final inter = (b2b[1]['inv'] as List).single as Map;
    expect(((inter['itms'] as List).single as Map)['itm_det'],
        {'txval': 500.0, 'rt': 12, 'iamt': 60.0, 'camt': 0, 'samt': 0, 'csamt': 0});
    final b2cs = (j['b2cs'] as List).cast<Map>();
    expect(b2cs.every((x) => x['sply_ty'] == 'INTRA' && x['pos'] == '24' && x['typ'] == 'OE'), isTrue);
    final note = ((j['cdnr'] as List).single as Map)['nt'] as List;
    expect((note.single as Map)['ntty'], 'C');
    final hsn = j['hsn'] as Map;
    expect((hsn['hsn_b2b'] as List).isNotEmpty, isTrue);
    expect((hsn['hsn_b2c'] as List).map((h) => (h as Map)['uqc']), contains('PRS'));
    final docs = ((j['doc_issue'] as Map)['doc_det'] as List).cast<Map>();
    expect(docs.map((d) => d['doc_num']), [1, 5]);
    // B2C large has no place of supply in CrizaVoise: left out of the file and named for the person.
    expect(j.containsKey('b2cl'), isFalse);
    expect(r.portalFileGaps.single, contains('B2C large'));
  });
}
