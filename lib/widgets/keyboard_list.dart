import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:crizavoise/widgets/keyboard_nav.dart';

/// The highlighted row of a list moved with the keyboard. One per list screen.
class KeyboardListController extends ChangeNotifier {
  int? _selected;
  final Map<int, GlobalKey> _keys = {};

  /// Highlighted row index (on the current page), or null.
  int? get selected => _selected;

  /// The key a row must carry (through [KeyboardListRow]) to be scrolled into view.
  GlobalKey keyFor(int index) => _keys.putIfAbsent(index, () => GlobalKey());

  void select(int? index, {int? count}) {
    if (index != null && count != null) {
      index = count == 0 ? null : index.clamp(0, count - 1);
    }
    if (_selected == index) return;
    _selected = index;
    notifyListeners();
    if (index != null) _reveal(index);
  }

  /// Forget the highlight (new page, new search, new filter).
  void clear() => select(null);

  void _reveal(int index) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _keys[index]?.currentContext;
      if (ctx == null) return;
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 100),
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 100),
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart);
    });
  }
}

/// Keyboard for a list screen, the same on every list (owner 2026-11-30: work without the mouse):
///
/// - Up / Down move the highlight; Down in the list's search box jumps into the list, Up on the first row goes back
///   to the search box.
/// - Enter opens the highlighted row ([onOpen]).
/// - Left / Right turn the page ([onPrevPage] / [onNextPage]) on paged lists.
/// - Home / End jump to the first / last row of the page.
/// - Esc clears the highlight; with nothing highlighted it goes on to the main window (back).
/// - Ctrl+F jumps to the list's search box, Ctrl+N makes a new record ([onNew]), from anywhere on the screen.
///
/// Keys never act while a text box other than [searchFocus] has focus, and Ctrl/Alt shortcuts pass through.
class KeyboardList extends StatefulWidget {
  final KeyboardListController controller;
  final int itemCount;
  final ValueChanged<int>? onOpen;
  final VoidCallback? onPrevPage;
  final VoidCallback? onNextPage;
  final FocusNode? searchFocus;
  final VoidCallback? onNew;
  final Widget child;

  const KeyboardList({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.child,
    this.onOpen,
    this.onPrevPage,
    this.onNextPage,
    this.searchFocus,
    this.onNew,
  });

  @override
  State<KeyboardList> createState() => _KeyboardListState();
}

class _KeyboardListState extends State<KeyboardList> {
  final FocusNode _node = FocusNode(debugLabel: 'KeyboardList');

  @override
  void dispose() {
    _node.dispose();
    super.dispose();
  }

  void _move(int to) {
    if (!_node.hasPrimaryFocus) _node.requestFocus();
    widget.controller.select(to, count: widget.itemCount);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent && e is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final hw = HardwareKeyboard.instance;
    // Ctrl+F / Ctrl+N work while typing too (same as Ctrl+F on the bill).
    if (e is KeyDownEvent &&
        hw.isControlPressed &&
        !hw.isAltPressed &&
        !hw.isShiftPressed) {
      if (e.logicalKey == LogicalKeyboardKey.keyF &&
          widget.searchFocus != null) {
        widget.controller.clear();
        widget.searchFocus!.requestFocus();
        return KeyEventResult.handled;
      }
      if (e.logicalKey == LogicalKeyboardKey.keyN && widget.onNew != null) {
        widget.onNew!();
        return KeyEventResult.handled;
      }
    }
    if (hw.isControlPressed || hw.isAltPressed || hw.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final key = e.logicalKey;
    final c = widget.controller;
    final n = widget.itemCount;
    final focus = FocusManager.instance.primaryFocus;

    if (isTypingFocused(focus)) {
      // Only the list's own search box hands over to the list, and only with Down.
      final inSearch =
          widget.searchFocus != null && focus == widget.searchFocus;
      if (inSearch && key == LogicalKeyboardKey.arrowDown && n > 0) {
        _move(c.selected ?? 0);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (key == LogicalKeyboardKey.arrowDown) {
      if (n == 0) return KeyEventResult.ignored;
      _move(c.selected == null ? 0 : c.selected! + 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      if (n == 0) return KeyEventResult.ignored;
      if ((c.selected ?? 0) == 0 && widget.searchFocus != null) {
        c.clear();
        widget.searchFocus!.requestFocus();
        return KeyEventResult.handled;
      }
      _move(c.selected == null ? n - 1 : c.selected! - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home && n > 0) {
      _move(0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end && n > 0) {
      _move(n - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft && widget.onPrevPage != null) {
      c.clear();
      widget.onPrevPage!();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight && widget.onNextPage != null) {
      c.clear();
      widget.onNextPage!();
      return KeyEventResult.handled;
    }
    if ((key == LogicalKeyboardKey.enter ||
            key == LogicalKeyboardKey.numpadEnter) &&
        c.selected != null &&
        c.selected! < n &&
        widget.onOpen != null) {
      widget.onOpen!(c.selected!);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape && c.selected != null) {
      c.clear();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _node,
      autofocus: true,
      onKeyEvent: _onKey,
      child: widget.child,
    );
  }
}

/// One row of a [KeyboardList]: the same highlight everywhere (a 3 px bar on the left and a light tint) while it is
/// the keyboard's row.
class KeyboardListRow extends StatelessWidget {
  final KeyboardListController controller;
  final int index;
  final Widget child;

  const KeyboardListRow(
      {super.key,
      required this.controller,
      required this.index,
      required this.child});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return ListenableBuilder(
      listenable: controller,
      child: child,
      builder: (context, child) {
        final on = controller.selected == index;
        return Container(
          key: controller.keyFor(index),
          foregroundDecoration: on
              ? BoxDecoration(
                  color: primary.withValues(alpha: 0.06),
                  border: Border(left: BorderSide(color: primary, width: 3)),
                )
              : null,
          child: child,
        );
      },
    );
  }
}
