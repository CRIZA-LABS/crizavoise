import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/models/product_price_history.dart';

/// Sale and purchase prices of one product, for the item info popup
/// (Ctrl+I). Read-only; nothing here changes stock or totals.
class ProductPriceHistoryService {
  static final _db = DatabaseHelper();

  // Price per unit as billed, after the line discount, before extra costs.
  // Same discount rules as ReportService._invoiceItemNetSql.
  static const _soldUnitSql = 'CASE WHEN ii.discount_is_percent = 1 '
      'THEN COALESCE(ii.unit_price, ii.product_price) * (1 - ii.discount / 100.0) '
      'WHEN ii.discount_per_unit = 1 '
      'THEN COALESCE(ii.unit_price, ii.product_price) - ii.discount '
      'ELSE COALESCE(ii.unit_price, ii.product_price) - ii.discount / ii.quantity END';

  // Saved, real sales only: no drafts, trash, declined bills or quotations.
  static const _salesWhere = 'ii.product_id = ? AND ii.quantity > 0 '
      'AND i.deleted_at IS NULL AND i.is_draft = 0 '
      "AND i.type = 'Invoice' "
      "AND (i.status IS NULL OR i.status != 'declined')";

  static const _saleCols = 'i.date AS date, i.customer_id AS customer_id, '
      'i.customer_name AS customer_name, '
      "COALESCE(NULLIF(i.custom_invoice_number, ''), i.invoice_number) AS number, "
      'ii.quantity AS quantity, ($_soldUnitSql) AS unit_price';

  static Future<ProductPriceHistory> load(String productId,
      {String? customerId, int recent = 5}) async {
    final db = await _db.database;
    final from =
        'FROM invoice_items ii JOIN invoices i ON i.id = ii.invoice_id '
        'WHERE $_salesWhere';

    final agg = (await db.rawQuery(
      'SELECT COUNT(*) AS n, COALESCE(SUM(ii.quantity), 0) AS units, '
      'MIN($_soldUnitSql) AS lo, MAX($_soldUnitSql) AS hi, '
      'SUM(($_soldUnitSql) * ii.quantity) AS value '
      '$from',
      [productId],
    ))
        .first;

    final sales = await db.rawQuery(
      'SELECT $_saleCols $from ORDER BY i.date DESC LIMIT ?',
      [productId, recent],
    );

    var customerSales = const <Map<String, Object?>>[];
    if (customerId != null && customerId.isNotEmpty) {
      customerSales = await db.rawQuery(
        'SELECT $_saleCols $from AND i.customer_id = ? '
        'ORDER BY i.date DESC LIMIT 3',
        [productId, customerId],
      );
    }

    final purchases = await db.rawQuery(
      'SELECT b.bill_date AS date, b.supplier_name AS supplier, '
      'b.bill_number AS number, pi.quantity AS quantity, '
      'pi.cost_per_unit AS unit_price '
      'FROM purchase_bill_items pi JOIN purchase_bills b ON b.id = pi.bill_id '
      'WHERE pi.product_id = ? AND b.deleted_at IS NULL AND b.is_draft = 0 '
      'ORDER BY b.bill_date DESC LIMIT 3',
      [productId],
    );

    double? d(Object? v) => (v as num?)?.toDouble();
    final units = d(agg['units']) ?? 0;
    return ProductPriceHistory(
      saleCount: (agg['n'] as num?)?.toInt() ?? 0,
      unitsSold: units,
      lowestSold: d(agg['lo']),
      highestSold: d(agg['hi']),
      averageSold: units > 0 ? (d(agg['value']) ?? 0) / units : null,
      recentSales: sales.map(PriceLine.sale).toList(),
      customerSales: customerSales.map(PriceLine.sale).toList(),
      purchases: purchases.map(PriceLine.purchase).toList(),
    );
  }
}
