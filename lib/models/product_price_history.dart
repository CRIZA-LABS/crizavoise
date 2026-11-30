/// One past sale or purchase of a product.
class PriceLine {
  final DateTime? date;
  final String party; // customer or supplier
  final String number; // invoice or bill number
  final double quantity;
  final double unitPrice;

  const PriceLine({
    required this.date,
    required this.party,
    required this.number,
    required this.quantity,
    required this.unitPrice,
  });

  static double _d(Object? v) => (v as num?)?.toDouble() ?? 0;

  factory PriceLine.sale(Map<String, Object?> r) => PriceLine(
        date: DateTime.tryParse('${r['date'] ?? ''}'),
        party: '${r['customer_name'] ?? ''}',
        number: '${r['number'] ?? ''}',
        quantity: _d(r['quantity']),
        unitPrice: _d(r['unit_price']),
      );

  factory PriceLine.purchase(Map<String, Object?> r) => PriceLine(
        date: DateTime.tryParse('${r['date'] ?? ''}'),
        party: '${r['supplier'] ?? ''}',
        number: '${r['number'] ?? ''}',
        quantity: _d(r['quantity']),
        unitPrice: _d(r['unit_price']),
      );
}

/// What the item info popup shows beyond the product's own fields.
class ProductPriceHistory {
  final int saleCount;
  final double unitsSold;
  final double? lowestSold;
  final double? highestSold;
  final double? averageSold;
  final List<PriceLine> recentSales;
  final List<PriceLine> customerSales; // to the customer on the open bill
  final List<PriceLine> purchases;

  const ProductPriceHistory({
    this.saleCount = 0,
    this.unitsSold = 0,
    this.lowestSold,
    this.highestSold,
    this.averageSold,
    this.recentSales = const [],
    this.customerSales = const [],
    this.purchases = const [],
  });

  static const empty = ProductPriceHistory();
}
