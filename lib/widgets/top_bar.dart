import 'dart:async';

import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/customer.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/models/product.dart';
import 'package:crizavoise/providers/repositories.dart';
import 'package:crizavoise/theme/swatch.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/utils/formatters.dart';
import 'package:crizavoise/widgets/keyboard_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One entry of the account menu at the right of the top bar.
class TopBarMenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool dot;
  final bool danger;
  const TopBarMenuItem(this.icon, this.label, this.onTap,
      {this.dot = false, this.danger = false});
}

/// The bar above every main screen: company, search, New invoice, key hints,
/// help and the account menu. It sits on the window background next to the
/// sidebar; the screen below it is a rounded panel.
class TopBar extends StatelessWidget {
  final Widget? company;
  final VoidCallback onNewInvoice;
  final VoidCallback onHelp;
  final String userName;
  final String userRole;
  final List<TopBarMenuItem> menu;
  final bool menuDot;
  final void Function(Product) onOpenProduct;
  final void Function(Customer) onOpenCustomer;
  final void Function(Invoice) onOpenInvoice;
  final FocusNode searchFocus;

  const TopBar({
    super.key,
    this.company,
    required this.onNewInvoice,
    required this.onHelp,
    required this.userName,
    required this.userRole,
    required this.menu,
    required this.onOpenProduct,
    required this.onOpenCustomer,
    required this.onOpenInvoice,
    required this.searchFocus,
    this.menuDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 60,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 10, 12, 8),
        child: LayoutBuilder(builder: (context, c) {
          final narrow = c.maxWidth < 760;
          return Row(
            children: [
              if (company != null && !narrow) ...[
                company!,
                const SizedBox(width: CvSpace.sm),
              ],
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: GlobalSearch(
                      focusNode: searchFocus,
                      onOpenProduct: onOpenProduct,
                      onOpenCustomer: onOpenCustomer,
                      onOpenInvoice: onOpenInvoice,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: CvSpace.sm),
              KeyHint(
                keyLabel: 'N',
                child: narrow
                    ? IconButton.filled(
                        tooltip: l10n.quickActionNewInvoice,
                        onPressed: onNewInvoice,
                        icon: const Icon(Icons.add_rounded),
                      )
                    : FilledButton.icon(
                        onPressed: onNewInvoice,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: Text(l10n.quickActionNewInvoice),
                      ),
              ),
              const SizedBox(width: CvSpace.xs),
              ValueListenableBuilder<bool>(
                valueListenable: KeyHints.visible,
                builder: (context, on, _) => IconButton(
                  tooltip:
                      '${on ? l10n.keyNavHideHints : l10n.keyNavShowHints} (K)',
                  isSelected: on,
                  onPressed: KeyHints.toggle,
                  icon: Icon(
                      on ? Icons.keyboard_rounded : Icons.keyboard_outlined),
                  color: on ? scheme.primary : scheme.onSurfaceVariant,
                ),
              ),
              IconButton(
                tooltip: l10n.helpSearchTooltip,
                onPressed: onHelp,
                icon: const Icon(Icons.help_outline_rounded),
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: CvSpace.xs),
              _AccountMenu(
                  name: userName, role: userRole, items: menu, dot: menuDot),
            ],
          );
        }),
      ),
    );
  }
}

class _AccountMenu extends StatelessWidget {
  final String name, role;
  final List<TopBarMenuItem> items;
  final bool dot;
  const _AccountMenu(
      {required this.name,
      required this.role,
      required this.items,
      required this.dot});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return PopupMenuButton<int>(
      tooltip: name,
      offset: const Offset(0, 46),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CvRadius.md)),
      onSelected: (i) => items[i].onTap(),
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: TextStyle(
                      color: scheme.onSurface, fontWeight: FontWeight.w600)),
              Text(role,
                  style:
                      TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
            ],
          ),
        ),
        const PopupMenuDivider(),
        for (var i = 0; i < items.length; i++)
          PopupMenuItem<int>(
            value: i,
            child: Row(children: [
              Icon(items[i].icon,
                  size: 20,
                  color:
                      items[i].danger ? scheme.error : scheme.onSurfaceVariant),
              const SizedBox(width: 12),
              Expanded(
                child: Text(items[i].label,
                    style: TextStyle(
                        color: items[i].danger ? scheme.error : null)),
              ),
              if (items[i].dot)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: CvSwatch.warning, shape: BoxShape.circle),
                ),
            ]),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: scheme.primary.withValues(alpha: 0.12),
              child: Text(initial,
                  style: TextStyle(
                      color: scheme.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
            ),
            if (dot)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: CvSwatch.warning,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: scheme.surfaceContainer, width: 1.5),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A search hit: product, customer or bill.
class _Hit {
  final IconData icon;
  final String title, subtitle;
  final String? trailing;
  final VoidCallback open;
  const _Hit(this.icon, this.title, this.subtitle, this.trailing, this.open);
}

/// Search items, customers and bills from any screen. Up/Down pick a result,
/// Enter opens it (an item opens its price info), Esc closes the list.
/// Ctrl+K or "/" jumps here.
class GlobalSearch extends ConsumerStatefulWidget {
  final FocusNode focusNode;
  final void Function(Product) onOpenProduct;
  final void Function(Customer) onOpenCustomer;
  final void Function(Invoice) onOpenInvoice;

  const GlobalSearch({
    super.key,
    required this.focusNode,
    required this.onOpenProduct,
    required this.onOpenCustomer,
    required this.onOpenInvoice,
  });

  @override
  ConsumerState<GlobalSearch> createState() => _GlobalSearchState();
}

class _GlobalSearchState extends ConsumerState<GlobalSearch> {
  final _ctrl = TextEditingController();
  final _link = LayerLink();
  final _portal = OverlayPortalController();
  Timer? _debounce;
  List<_Hit> _hits = const [];
  List<String> _sections = const []; // header shown before hit i, or ''
  int _cursor = 0;
  int _query = 0; // drops answers to older queries
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocus);
    HardwareKeyboard.instance.addHandler(_ctrlK);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_ctrlK);
    widget.focusNode.removeListener(_onFocus);
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  bool _ctrlK(KeyEvent e) {
    if (!mounted || e is! KeyDownEvent) return false;
    if (e.logicalKey != LogicalKeyboardKey.keyK ||
        !HardwareKeyboard.instance.isControlPressed) {
      return false;
    }
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    widget.focusNode.requestFocus();
    _ctrl.selection =
        TextSelection(baseOffset: 0, extentOffset: _ctrl.text.length);
    return true;
  }

  void _onFocus() {
    if (!widget.focusNode.hasFocus) {
      // Let a click on a result land before the list closes.
      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted && !widget.focusNode.hasFocus) _portal.hide();
      });
    } else if (_hits.isNotEmpty) {
      _portal.show();
    }
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 180), () => _search(text));
  }

  Future<void> _search(String text) async {
    final q = text.trim();
    final id = ++_query;
    if (q.isEmpty) {
      setState(() {
        _hits = const [];
        _sections = const [];
      });
      _portal.hide();
      return;
    }
    setState(() => _searching = true);
    final l10n = AppLocalizations.of(context)!;
    List<Product> products = const [];
    List<Customer> customers = const [];
    List<Invoice> invoices = const [];
    try {
      final r = await Future.wait([
        ref
            .read(productRepositoryProvider)
            .getProductsPaginated(offset: 0, limit: 6, query: q),
        ref
            .read(customerRepositoryProvider)
            .getCustomerListPage(offset: 0, limit: 4, query: q),
        ref
            .read(invoiceRepositoryProvider)
            .getInvoicesPaginated(page: 0, pageSize: 4, searchQuery: q),
      ]);
      products = r[0] as List<Product>;
      customers = r[1] as List<Customer>;
      invoices = r[2] as List<Invoice>;
    } catch (_) {}
    if (!mounted || id != _query) return;
    final hits = <_Hit>[];
    final sections = <String>[];
    void add(String section, _Hit h, bool first) {
      sections.add(first ? section : '');
      hits.add(h);
    }

    for (var i = 0; i < products.length; i++) {
      final p = products[i];
      add(
          l10n.globalSearchItems,
          _Hit(
            Icons.inventory_2_outlined,
            p.name,
            [
              if ((p.quickCode ?? '').isNotEmpty) p.quickCode!,
              if (p.type == 'product' && !p.unlimitedStock)
                l10n.globalSearchStock('${p.stock}'),
            ].join(' · '),
            AmountFormat.money(p.price),
            () => widget.onOpenProduct(p),
          ),
          i == 0);
    }
    for (var i = 0; i < customers.length; i++) {
      final c = customers[i];
      add(
          l10n.globalSearchCustomers,
          _Hit(
            Icons.person_outline_rounded,
            c.name,
            [c.businessName, c.phone].where((s) => s.isNotEmpty).join(' · '),
            null,
            () => widget.onOpenCustomer(c),
          ),
          i == 0);
    }
    for (var i = 0; i < invoices.length; i++) {
      final inv = invoices[i];
      final number = (inv.customInvoiceNumber ?? '').isNotEmpty
          ? inv.customInvoiceNumber!
          : inv.invoiceNumber ?? inv.id;
      add(
          l10n.globalSearchBills,
          _Hit(
            Icons.receipt_long_outlined,
            '${inv.type} $number',
            '${inv.customer.name} · ${AppFormatters.formatShortDate(inv.date)}',
            null,
            () => widget.onOpenInvoice(inv),
          ),
          i == 0);
    }
    setState(() {
      _hits = hits;
      _sections = sections;
      _cursor = 0;
      _searching = false;
    });
    if (widget.focusNode.hasFocus) _portal.show();
  }

  void _open(int i) {
    if (i < 0 || i >= _hits.length) return;
    final hit = _hits[i];
    _portal.hide();
    widget.focusNode.unfocus();
    hit.open();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent && e is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.escape) {
      if (_portal.isShowing) {
        _portal.hide();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored; // KeyboardNav: leave the box
    }
    if (_hits.isEmpty) return KeyEventResult.ignored;
    if (k == LogicalKeyboardKey.arrowDown) {
      setState(() => _cursor = (_cursor + 1) % _hits.length);
      _portal.show();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowUp) {
      setState(() => _cursor = (_cursor - 1 + _hits.length) % _hits.length);
      _portal.show();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.numpadEnter) {
      _open(_cursor);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: (context) => Positioned(
          width: 520,
          child: CompositedTransformFollower(
            link: _link,
            targetAnchor: Alignment.bottomLeft,
            offset: const Offset(0, 6),
            child: _results(context, scheme, l10n),
          ),
        ),
        child: Focus(
          onKeyEvent: _onKey,
          child: TextField(
            controller: _ctrl,
            focusNode: widget.focusNode,
            onChanged: _onChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: scheme.surface,
              hintText: l10n.globalSearchHint,
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              suffixIcon: _searching
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Center(
                        widthFactor: 1,
                        child: KeyCap('Ctrl K'),
                      ),
                    ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(CvRadius.pill),
                borderSide: BorderSide(color: scheme.outlineVariant),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(CvRadius.pill),
                borderSide: BorderSide(color: scheme.outlineVariant),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(CvRadius.pill),
                borderSide: BorderSide(color: scheme.primary, width: 1.5),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _results(
      BuildContext context, ColorScheme scheme, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Material(
      elevation: 6,
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CvRadius.md),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 460),
        child: _hits.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(CvSpace.md),
                child: Text(l10n.globalSearchNothing,
                    style: TextStyle(color: scheme.onSurfaceVariant)),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 6),
                shrinkWrap: true,
                itemCount: _hits.length,
                itemBuilder: (context, i) {
                  final h = _hits[i];
                  final selected = i == _cursor;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_sections[i].isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
                          child: Text(_sections[i].toUpperCase(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  letterSpacing: 0.6)),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Material(
                          color: selected
                              ? scheme.primary.withValues(alpha: 0.08)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(CvRadius.sm),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(CvRadius.sm),
                            onTap: () => _open(i),
                            onHover: (on) {
                              if (on && _cursor != i) {
                                setState(() => _cursor = i);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              child: Row(children: [
                                Icon(h.icon,
                                    size: 20,
                                    color: selected
                                        ? scheme.primary
                                        : scheme.onSurfaceVariant),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(h.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w600)),
                                      if (h.subtitle.isNotEmpty)
                                        Text(h.subtitle,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                    color: scheme
                                                        .onSurfaceVariant)),
                                    ],
                                  ),
                                ),
                                if (h.trailing != null)
                                  Text(h.trailing!,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600)),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
