// A realistic test shop: a machine tools and hardware shop in Kanodar, Gujarat. Everything goes in through the
// app's own services (stock moves with bills and invoices, numbers come from the numbering service), so the data is
// what the app itself would have made. Test data only: the GSTINs are made up but in the right format.
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/database/company_info_service.dart';
import 'package:crizavoise/database/customer_service.dart';
import 'package:crizavoise/database/invoice_service.dart';
import 'package:crizavoise/database/payment_service.dart';
import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/database/purchase_bill_service.dart';
import 'package:crizavoise/database/return_service.dart';
import 'package:crizavoise/database/supplier_service.dart';
import 'package:crizavoise/models/company_info.dart';
import 'package:crizavoise/models/customer.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/models/invoice_item.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/models/purchase_bill.dart';
import 'package:crizavoise/models/purchase_bill_item.dart';
import 'package:crizavoise/models/supplier.dart';

/// EAN-13 with a correct check digit, from a 12-digit body.
String ean13(String body12) {
  final d = body12.split('').map(int.parse).toList();
  final sum = [for (var i = 0; i < 12; i++) d[i] * (i.isEven ? 1 : 3)].fold(0, (a, b) => a + b);
  return '$body12${(10 - sum % 10) % 10}';
}

/// What the seed did, so a test can check the app's results against it.
class SeedFacts {
  final opening = <String, int>{}; // product id -> opening stock
  final bought = <String, double>{}; // product id -> quantity on final purchase bills
  final sold = <String, double>{}; // product id -> quantity on final invoices (not quotations or drafts)
  final returned = <String, double>{}; // product id -> quantity on credit notes
  final invoices = <Invoice>[]; // final invoices as saved
  int quotations = 0, drafts = 0, creditNotes = 0, purchaseBills = 0;
  double paid = 0;
}

const shopGstin = '24AAQFC1234M1Z6';

Future<SeedFacts> seedMachineToolsShop() async {
  final f = SeedFacts();

  await CompanyInfoService.insertCompanyInfo(CompanyInfo(
    name: 'CRIZA Machine Tools',
    address: 'Shop 7, Palanpur-Ahmedabad Highway, Kanodar, Banaskantha, Gujarat 385520',
    phone: '98250 00000',
    email: 'test@criza.dev',
    website: '',
    gstin: shopGstin,
    panNumber: 'AAQFC1234M',
    country: 'India',
  ));

  // ── Products: id, name, HSN, GST %, price, purchase price, opening stock, unit, quick code, barcode ──────────────
  final p = <String, Product>{};
  void add(String id, String name, String hsn, int gst, double price, double cost, int stock, String unit,
      {String? quick, String? barcode, String type = 'product', String description = '', bool unlimited = false}) {
    p[id] = Product(
      id: id,
      name: name,
      description: description,
      price: price,
      purchasePrice: cost,
      stock: stock,
      hsncode: hsn,
      tax_rate: gst,
      unit: unit,
      quickCode: quick,
      barcode: barcode,
      type: type,
      unlimitedStock: unlimited,
      lowStockLimit: type == 'product' ? 3 : null,
    );
    f.opening[id] = stock;
  }

  add('drill', 'Bosch GSB 500 RE Impact Drill Kit', '8467', 18, 2999, 2350, 12, 'pcs',
      quick: 'BD5', barcode: ean13('890123456001'), description: '500 W, 13 mm chuck, with 100-piece accessory kit');
  add('grinder-b', 'Bosch GWS 600 Angle Grinder 100 mm', '8467', 18, 2650, 2050, 8, 'pcs', quick: 'BG6', barcode: ean13('890123456002'));
  add('grinder-m', 'Makita M9506B Angle Grinder 100 mm', '8467', 18, 2890, 2250, 3, 'pcs', quick: 'MG9', barcode: ean13('890123456003'));
  add('screwset', 'Stanley Screwdriver Set 7 pcs', '8205', 18, 449, 310, 25, 'set', quick: 'SS7', barcode: ean13('890123456004'));
  add('spanner', 'Taparia Combination Spanner Set 8 pcs', '8204', 18, 1180, 880, 10, 'set', quick: 'TS8', barcode: ean13('890123456005'));
  add('cutwheel', 'Norton Cutting Wheel 4 inch (box of 25)', '6804', 18, 625, 450, 40, 'box', quick: 'NC4', barcode: ean13('890123456006'));
  add('bitset', 'Bosch HSS Drill Bit Set 13 pcs', '8207', 18, 899, 640, 15, 'set', quick: 'BB13', barcode: ean13('890123456007'));
  add('bit10', 'Addison HSS Drill Bit 10 mm', '8207', 18, 165, 110, 60, 'pcs', quick: 'AB10');
  add('electrode', 'Ador Welding Electrode 3.15 mm (5 kg)', '8311', 18, 1350, 1080, 6, 'pack', quick: 'WE3', barcode: ean13('890123456009'));
  add('vernier', 'Mitutoyo Vernier Caliper 150 mm', '9017', 18, 3450, 2800, 4, 'pcs', quick: 'MV150', barcode: ean13('890123456010'));
  add('vice', 'Bench Vice 6 inch', '8205', 18, 2100, 1600, 2, 'pcs', quick: 'BV6');
  add('tape', 'Freeman Measuring Tape 5 m', '9017', 18, 160, 105, 50, 'pcs', quick: 'FT5', barcode: ean13('890123456012'));
  add('oil', 'Servo Cutting Oil 5 L', '3403', 18, 1250, 980, 9, 'can', quick: 'CO5');
  add('gloves', 'Cotton Safety Gloves', '6116', 5, 45, 28, 200, 'pair', quick: 'GL', barcode: ean13('890123456014'));
  add('goggles', 'Safety Goggles Clear', '9004', 18, 120, 75, 35, 'pcs', quick: 'SG', barcode: ean13('890123456015'));
  add('emery', 'Emery Paper Sheets (pack of 50)', '6805', 18, 550, 400, 12, 'pack', quick: 'EP50');
  add('chuck', 'Lathe Chuck 4-Jaw 200 mm', '8466', 18, 7800, 6200, 1, 'pcs', quick: 'LC200');
  add('hacksaw', 'Hacksaw Blade 12 inch (pack of 10)', '8202', 18, 220, 150, 30, 'pack', quick: 'HB10', barcode: ean13('890123456018'));
  add('bolt', 'MS Hex Bolt M10 x 50', '7318', 18, 140, 105, 75, 'kg', quick: 'MB10');
  add('gwheel', 'Grinding Wheel 6 x 1 inch', '6804', 18, 480, 350, 0, 'pcs', quick: 'GW6');
  add('brush', 'Wire Cup Brush 4 inch', '9603', 18, 180, 120, 22, 'pcs', quick: 'WB4');
  add('wrench', 'Pipe Wrench 14 inch', '8204', 18, 690, 500, 7, 'pcs', quick: 'PW14', barcode: ean13('890123456022'));
  add('wire', 'Electric Wire 1.5 sq mm (90 m roll)', '8544', 18, 1450, 1180, 10, 'roll', quick: 'EW15');
  add('repair', 'Power Tool Repair (labour)', '998719', 18, 650, 0, 0, 'nos', type: 'service', unlimited: true, quick: 'REP');
  for (final x in p.values) {
    await ProductService.insertProduct(x);
  }

  // ── Customers ───────────────────────────────────────────────────────────────────────────────────────────────────
  final c = <String, Customer>{
    'ske': Customer(id: 'ske', name: 'Shree Krishna Engineering Works', businessName: 'Shree Krishna Engineering Works', email: '', phone: '94260 11223', address: 'GIDC, Palanpur, Gujarat', gstin: '24AAKFS4521K1Z3'),
    'pf': Customer(id: 'pf', name: 'Patel Fabrication', businessName: 'Patel Fabrication', email: '', phone: '98795 44556', address: 'Deesa Highway, Deesa, Gujarat', gstin: '24ABTPP7788Q1ZM'),
    'osi': Customer(id: 'osi', name: 'Om Sai Industries', businessName: 'Om Sai Industries', email: 'accounts@omsai.example', phone: '99250 77889', address: 'Mehsana, Gujarat', gstin: '24AACCO5566R1Z2'),
    'rsf': Customer(id: 'rsf', name: 'Rajasthan Steel Fab', businessName: 'Rajasthan Steel Fab', email: '', phone: '94141 22334', address: 'Abu Road, Rajasthan', gstin: '08AAHFR3344L1Z9'),
    'mtd': Customer(id: 'mtd', name: 'Mumbai Tools Distributors', businessName: 'Mumbai Tools Distributors', email: 'orders@mtd.example', phone: '98200 55667', address: 'Lohar Chawl, Mumbai, Maharashtra', gstin: '27AAECM9012P1Z4'),
    'ramesh': Customer(id: 'ramesh', name: 'Ramesh Thakor', email: '', phone: '97250 33445', address: 'Kanodar', gstin: ''),
    'mahesh': Customer(id: 'mahesh', name: 'Mahesh Chaudhary', email: '', phone: '96240 99881', address: 'Chandisar', gstin: ''),
    'garage': Customer(id: 'garage', name: 'Kanodar Auto Garage', email: '', phone: '99099 12121', address: 'Kanodar Bus Stand', gstin: ''),
    'imran': Customer(id: 'imran', name: 'Imran Shaikh', email: '', phone: '98980 45454', address: 'Palanpur', gstin: ''),
    'walkin': Customer(id: 'walkin', name: 'Walk-in Customer', email: '', phone: '', address: '', gstin: ''),
  };
  for (final x in c.values) {
    await CustomerService.insertCustomer(x);
  }

  // ── Suppliers and purchase bills (stock in) ─────────────────────────────────────────────────────────────────────
  final s = <String, Supplier>{
    'gpt': Supplier(id: 'gpt', name: 'Gujarat Power Tools Pvt Ltd', phone: '079 4000 1122', address: 'Naroda, Ahmedabad', gstin: '24AABCG7788H1Z5'),
    'sai': Supplier(id: 'sai', name: 'Sai Abrasives', phone: '0281 255 3344', address: 'Aji GIDC, Rajkot', gstin: '24ABIFS2233N1Z8'),
    'mhm': Supplier(id: 'mhm', name: 'Mumbai Hardware Mart', phone: '022 2345 6789', address: 'Lohar Chawl, Mumbai', gstin: '27AAGFM4455D1Z1'),
    'jas': Supplier(id: 'jas', name: 'Jay Ambe Steel', phone: '98252 66778', address: 'Palanpur', gstin: ''),
  };
  for (final x in s.values) {
    await SupplierService.insertSupplier(x);
  }
  Future<void> bill(String id, String sup, String no, DateTime date, List<(String, double)> lines) async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
      id: id,
      supplierId: sup,
      supplierName: s[sup]!.name,
      billNumber: no,
      billDate: date,
      items: [
        for (final (pid, q) in lines)
          PurchaseBillItem(productId: pid, productName: p[pid]!.name, quantity: q, costPerUnit: p[pid]!.purchasePrice, taxRate: p[pid]!.tax_rate.toDouble()),
      ],
    ));
    for (final (pid, q) in lines) {
      f.bought[pid] = (f.bought[pid] ?? 0) + q;
    }
    f.purchaseBills++;
  }

  await bill('pb1', 'gpt', 'GPT/2026/1189', DateTime(2026, 10, 3), [('drill', 6), ('grinder-b', 4), ('bitset', 10)]);
  await bill('pb2', 'sai', 'SA-4471', DateTime(2026, 10, 9), [('cutwheel', 20), ('emery', 10), ('gwheel', 6)]);
  await bill('pb3', 'mhm', 'MHM/889', DateTime(2026, 10, 21), [('spanner', 6), ('wrench', 5), ('hacksaw', 20)]);
  await bill('pb4', 'jas', 'JAS-102', DateTime(2026, 11, 4), [('bolt', 50)]);
  await bill('pb5', 'gpt', 'GPT/2026/1302', DateTime(2026, 11, 12), [('grinder-m', 4), ('vernier', 2), ('drill', 4)]);

  // ── Invoices ────────────────────────────────────────────────────────────────────────────────────────────────────
  var n = 0;
  Future<Invoice> sell(String cust, DateTime date, List<(String, double)> lines,
      {bool inter = false, String type = 'Invoice', bool draft = false, DateTime? due, double pay = 0, String method = 'Cash', DateTime? paidOn}) async {
    final number = draft ? null : await InvoiceService.generateNextInvoiceNumber(type);
    final inv = Invoice(
      id: 'seed-${type.toLowerCase().replaceAll(' ', '-')}-${n++}',
      invoiceNumber: number,
      customer: c[cust]!,
      items: [for (final (pid, q) in lines) InvoiceItem(product: p[pid]!, quantity: q)],
      date: date,
      dueDate: due,
      type: type,
      taxMode: TaxMode.perItem,
      isInterState: inter,
      isDraft: draft,
    );
    await InvoiceService.insertInvoice(inv);
    if (type == 'Quotation') {
      f.quotations++;
    } else if (draft) {
      f.drafts++;
    } else {
      f.invoices.add(inv);
      for (final (pid, q) in lines) {
        f.sold[pid] = (f.sold[pid] ?? 0) + q;
      }
    }
    if (pay > 0) {
      final saved = (await InvoiceService.getInvoiceById(inv.id))!;
      final amount = pay >= 1 ? saved.total : (saved.total * pay).roundToDouble();
      await PaymentService.addPayment(invoice: saved, amountPaid: amount, datePaid: paidOn ?? date, paymentMethod: method);
      f.paid += amount;
    }
    return inv;
  }

  DateTime d(int m, int day) => DateTime(2026, m, day, 11, 30);
  await sell('ske', d(10, 2), [('drill', 2), ('bitset', 2), ('goggles', 4)], due: d(10, 17), pay: 1, method: 'Bank Transfer', paidOn: d(10, 15));
  await sell('walkin', d(10, 3), [('gloves', 10), ('tape', 1)], pay: 1, method: 'Cash');
  await sell('ramesh', d(10, 5), [('hacksaw', 2), ('bit10', 3)], pay: 1, method: 'UPI');
  await sell('pf', d(10, 7), [('electrode', 2), ('cutwheel', 4), ('gloves', 20)], due: d(10, 22), pay: 1, method: 'Bank Transfer', paidOn: d(10, 20));
  await sell('rsf', d(10, 9), [('grinder-b', 3), ('cutwheel', 6), ('emery', 3)], inter: true, due: d(10, 24), pay: 0.5, method: 'Bank Transfer', paidOn: d(10, 25));
  await sell('garage', d(10, 11), [('spanner', 1), ('screwset', 2), ('repair', 1)], pay: 1, method: 'UPI');
  await sell('walkin', d(10, 12), [('gloves', 6), ('goggles', 2)], pay: 1);
  await sell('osi', d(10, 14), [('vernier', 1), ('oil', 2), ('bolt', 10)], due: d(10, 29), pay: 1, method: 'Bank Transfer', paidOn: d(11, 2));
  await sell('mahesh', d(10, 16), [('drill', 1)], pay: 1, method: 'UPI');
  await sell('mtd', d(10, 18), [('grinder-m', 2), ('wrench', 3), ('hacksaw', 10)], inter: true, due: d(11, 2));
  await sell('ske', d(10, 22), [('cutwheel', 10), ('bit10', 20), ('emery', 4)], due: d(11, 6), pay: 0.4, method: 'Bank Transfer', paidOn: d(11, 1));
  await sell('imran', d(10, 25), [('wire', 2), ('tape', 2)], pay: 1, method: 'Cash');
  await sell('walkin', d(10, 28), [('brush', 2), ('gloves', 4)], pay: 1, method: 'UPI');
  await sell('pf', d(10, 30), [('electrode', 3), ('vice', 1)], due: d(11, 14), pay: 1, method: 'Bank Transfer', paidOn: d(11, 12));
  await sell('garage', d(11, 2), [('repair', 2), ('brush', 1)], pay: 1, method: 'Cash');
  await sell('ramesh', d(11, 4), [('screwset', 1), ('tape', 1)], pay: 1, method: 'UPI');
  await sell('osi', d(11, 6), [('drill', 2), ('grinder-b', 2), ('bitset', 3)], due: d(11, 21));
  await sell('walkin', d(11, 8), [('gloves', 12), ('goggles', 3), ('hacksaw', 1)], pay: 1);
  await sell('rsf', d(11, 10), [('bolt', 25), ('cutwheel', 8)], inter: true, due: d(11, 25), pay: 1, method: 'Bank Transfer', paidOn: d(11, 24));
  await sell('ske', d(11, 13), [('vernier', 1), ('spanner', 2), ('oil', 1)], due: d(11, 28), pay: 1, method: 'Bank Transfer', paidOn: d(11, 27));
  await sell('mahesh', d(11, 15), [('wire', 1), ('brush', 2)], pay: 1, method: 'Cash');
  final pfReturnSource = await sell('pf', d(11, 18), [('grinder-m', 1), ('cutwheel', 5), ('gloves', 10)], due: d(12, 3));
  await sell('imran', d(11, 20), [('drill', 1), ('bitset', 1)], pay: 1, method: 'UPI');
  await sell('mtd', d(11, 22), [('spanner', 3), ('wrench', 2), ('vernier', 1)], inter: true, due: d(12, 7));
  await sell('walkin', d(11, 24), [('tape', 2), ('hacksaw', 1), ('gloves', 4)], pay: 1, method: 'Cash');
  await sell('ske', d(11, 26), [('emery', 2), ('bit10', 10), ('goggles', 6)], due: d(12, 11), pay: 1, method: 'Bank Transfer', paidOn: d(11, 29));
  await sell('garage', d(11, 28), [('repair', 1), ('oil', 1)], pay: 1, method: 'UPI');
  await sell('osi', d(11, 29), [('chuck', 1)], type: 'Quotation', due: d(12, 14)); // a quote, not a sale
  await sell('ramesh', d(11, 29), [('grinder-b', 1)], draft: true); // left as a draft

  // A return: Patel Fabrication sends back 5 pairs of gloves from their 18 Nov invoice (reduces what they owe).
  final saved = (await InvoiceService.getInvoiceById(pfReturnSource.id))!;
  final credit = Invoice(
    id: 'seed-credit-note-0',
    invoiceNumber: await InvoiceService.generateNextInvoiceNumber('Credit Note'),
    customer: c['pf']!,
    items: [InvoiceItem(product: p['gloves']!, quantity: 5)],
    date: d(11, 21),
    type: 'Credit Note',
    taxMode: TaxMode.perItem,
    originalInvoiceId: saved.id,
    originalInvoiceNumber: saved.invoiceNumber,
    originalInvoiceDate: saved.date,
    returnReason: 'Wrong size',
    creditSettlement: CreditSettlement.reduceInvoice,
  );
  await ReturnService.createCreditNote(creditNote: credit, originalInvoice: saved);
  f.creditNotes++;
  f.returned['gloves'] = 5;
  return f;
}
