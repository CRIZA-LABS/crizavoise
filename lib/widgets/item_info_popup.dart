import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/models/product_price_history.dart';
import 'package:crizavoise/models/user.dart';
import 'package:crizavoise/providers/repositories.dart';
import 'package:crizavoise/theme/swatch.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/utils/formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The key that opens and closes the item info popup.
const itemInfoKeyLabel = 'Ctrl + I';

bool _isItemInfoKey(KeyEvent e) =>
    e is KeyDownEvent &&
    e.logicalKey == LogicalKeyboardKey.keyI &&
    HardwareKeyboard.instance.isControlPressed &&
    !HardwareKeyboard.instance.isAltPressed &&
    !HardwareKeyboard.instance.isMetaPressed;

/// Runs [onPressed] on Ctrl+I while this widget's route is on top, wherever
/// focus is (also while typing in a search box, so it works mid-search).
class ItemInfoShortcut extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  const ItemInfoShortcut(
      {super.key, required this.onPressed, required this.child});

  @override
  State<ItemInfoShortcut> createState() => _ItemInfoShortcutState();
}

class _ItemInfoShortcutState extends State<ItemInfoShortcut> {
  /// One key press may reach several handlers (screen + open popup); only
  /// the first one on top acts.
  static Duration? _lastHandled;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent e) {
    if (!mounted || !_isItemInfoKey(e)) return false;
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    if (_lastHandled == e.timeStamp) return false;
    _lastHandled = e.timeStamp;
    widget.onPressed();
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Prices, stock and past sales of [product] in a popup. [customerId] and
/// [customerName] add "last prices to this customer". The buy price, margin
/// and purchases are hidden when Settings keeps the purchase price for
/// admins only and [user] is not an admin.
Future<void> showItemInfo(
  BuildContext context, {
  required Product product,
  User? user,
  String? customerId,
  String? customerName,
  String currencySymbol = '',
  VoidCallback? onEnter,
  String? enterLabel,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final config = await container
      .read(settingsRepositoryProvider)
      .getProductColumnsConfig();
  final hideCost = config.purchasePriceAdminOnly && !(user?.isAdmin() ?? false);
  var history = ProductPriceHistory.empty;
  if (product.id.isNotEmpty) {
    try {
      history = await container
          .read(productRepositoryProvider)
          .getPriceHistory(product.id, customerId: customerId);
    } catch (_) {}
  }
  if (!context.mounted) return;
  var entered = false;
  await showDialog<void>(
    context: context,
    builder: (context) {
      void enter() {
        entered = true;
        Navigator.of(context).pop();
      }

      // Enter runs [onEnter] (add the item, edit the line), Esc closes.
      return ItemInfoShortcut(
        onPressed: () => Navigator.of(context).pop(),
        child: CallbackShortcuts(
          bindings: {
            if (onEnter != null) ...{
              const SingleActivator(LogicalKeyboardKey.enter): enter,
              const SingleActivator(LogicalKeyboardKey.numpadEnter): enter,
            },
          },
          child: Focus(
            autofocus: true,
            child: _ItemInfoDialog(
              product: product,
              history: history,
              hideCost: hideCost,
              customerName: customerName,
              symbol: currencySymbol,
              enterLabel: onEnter == null ? null : enterLabel,
              onEnter: onEnter == null ? null : enter,
            ),
          ),
        ),
      );
    },
  );
  if (entered) onEnter?.call();
}

class _ItemInfoDialog extends StatelessWidget {
  final Product product;
  final ProductPriceHistory history;
  final bool hideCost;
  final String? customerName;
  final String symbol;
  final String? enterLabel;
  final VoidCallback? onEnter;

  const _ItemInfoDialog({
    this.enterLabel,
    this.onEnter,
    required this.product,
    required this.history,
    required this.hideCost,
    required this.customerName,
    required this.symbol,
  });

  String _money(double v) => symbol.isEmpty
      ? AmountFormat.money(v)
      : '$symbol ${AmountFormat.money(v)}';

  String _qty(double q) =>
      q == q.roundToDouble() ? q.toStringAsFixed(0) : q.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final p = product;
    final cost = p.purchasePrice;
    final hasCost = !hideCost && cost > 0;
    final margin = p.price - cost;
    final marginPct = p.price > 0 ? margin / p.price * 100 : 0.0;
    final unit = p.unit.isEmpty ? '' : ' / ${p.unit}';
    final tracked = p.type == 'product' && !p.unlimitedStock;

    final tiles = <(String, String, Color?)>[
      (
        l10n.itemInfoSell,
        '${_money(p.price)}$unit',
        null,
      ),
      if (!hideCost) (l10n.itemInfoBuy, cost > 0 ? _money(cost) : '-', null),
      if (hasCost)
        (
          l10n.itemInfoMargin,
          '${_money(margin)} (${marginPct.toStringAsFixed(1)}%)',
          margin < 0 ? CvSwatch.danger : CvSwatch.success,
        ),
      if (tracked)
        (
          l10n.itemInfoStock,
          '${p.stock}${p.unit.isEmpty ? '' : ' ${p.unit}'}',
          p.stock <= 0 ? CvSwatch.danger : null,
        ),
      if (history.lowestSold != null)
        (l10n.itemInfoLowest, _money(history.lowestSold!), null),
      if (history.highestSold != null)
        (l10n.itemInfoHighest, _money(history.highestSold!), null),
      if (history.averageSold != null)
        (l10n.itemInfoAverage, _money(history.averageSold!), null),
    ];

    Widget section(String title, List<PriceLine> lines) => Padding(
          padding: const EdgeInsets.only(top: CvSpace.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: theme.textTheme.labelLarge
                      ?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 4),
              for (final l in lines)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 84,
                        child: Text(AppFormatters.formatShortDate(l.date),
                            style: theme.textTheme.bodySmall),
                      ),
                      Expanded(
                        child: Text(
                          [l.party, l.number]
                              .where((s) => s.isNotEmpty)
                              .join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('${_qty(l.quantity)} × ',
                          style: theme.textTheme.bodySmall),
                      Text(_money(l.unitPrice),
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
            ],
          ),
        );

    final code = [
      if ((p.quickCode ?? '').isNotEmpty) p.quickCode!,
      if ((p.barcode ?? '').isNotEmpty) p.barcode!,
      if (p.hsncode.isNotEmpty) 'HSN ${p.hsncode}',
      '${p.tax_rate}% ${p.priceIncludesTax ? l10n.itemInfoTaxIncl : l10n.itemInfoTaxExcl}',
    ].join(' · ');

    return AlertDialog(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(code,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: CvSpace.sm,
                runSpacing: CvSpace.sm,
                children: [
                  for (final (label, value, color) in tiles)
                    Container(
                      width: 140,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(CvRadius.sm),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label,
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant)),
                          const SizedBox(height: 2),
                          Text(value,
                              maxLines: 2,
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: color ?? scheme.onSurface)),
                        ],
                      ),
                    ),
                ],
              ),
              if ((customerName ?? '').isNotEmpty &&
                  history.customerSales.isNotEmpty)
                section(l10n.itemInfoCustomer(customerName!),
                    history.customerSales),
              if (history.recentSales.isNotEmpty)
                section(
                    l10n.itemInfoRecent(
                        history.saleCount, _qty(history.unitsSold)),
                    history.recentSales)
              else
                Padding(
                  padding: const EdgeInsets.only(top: CvSpace.md),
                  child: Text(l10n.itemInfoNoSales,
                      style: theme.textTheme.bodySmall),
                ),
              if (!hideCost && history.purchases.isNotEmpty)
                section(l10n.itemInfoPurchases, history.purchases),
            ],
          ),
        ),
      ),
      actions: [
        Text(l10n.itemInfoCloseHint,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant)),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
        if (onEnter != null)
          FilledButton.icon(
            onPressed: onEnter,
            icon: const Icon(Icons.keyboard_return_rounded, size: 16),
            label: Text(enterLabel ?? 'OK'),
          ),
      ],
    );
  }
}
