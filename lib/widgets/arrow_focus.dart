import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Arrow keys for the whole app (owner, 2026-11-30: work without the mouse). It only gets the keys nothing closer
/// handled: lists (KeyboardList), bill lines, search results, the quantity box, menus and dialogs act first.
///
/// - In a one-line text box: Up / Down go to the previous / next field. Left / Right stay with the text cursor.
///   Multi-line boxes keep all their arrows.
/// - On a button, tile, switch or sidebar item: the arrow moves focus that way (Enter or Space presses it). When
///   nothing lies that way, Down / Right go to the next item and Up / Left to the previous one.
/// - With nothing focused yet, the first arrow focuses the first item on the screen.
class ArrowFocus extends StatelessWidget {
  final Widget child;
  const ArrowFocus({super.key, required this.child});

  static final _dirs = {
    LogicalKeyboardKey.arrowUp: TraversalDirection.up,
    LogicalKeyboardKey.arrowDown: TraversalDirection.down,
    LogicalKeyboardKey.arrowLeft: TraversalDirection.left,
    LogicalKeyboardKey.arrowRight: TraversalDirection.right,
  };

  /// The editable text the focus sits in, if any.
  static EditableText? _editable(FocusNode node) {
    final ctx = node.context;
    if (ctx == null) return null;
    if (ctx.widget is EditableText) return ctx.widget as EditableText;
    return ctx.findAncestorWidgetOfExactType<EditableText>();
  }

  static KeyEventResult handle(KeyEvent e) {
    if (e is! KeyDownEvent && e is! KeyRepeatEvent) return KeyEventResult.ignored;
    final dir = _dirs[e.logicalKey];
    if (dir == null) return KeyEventResult.ignored;
    final hw = HardwareKeyboard.instance;
    if (hw.isControlPressed || hw.isAltPressed || hw.isMetaPressed || hw.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    final node = FocusManager.instance.primaryFocus;
    if (node == null) return KeyEventResult.ignored;
    final forward = dir == TraversalDirection.down || dir == TraversalDirection.right;

    // Nothing in particular has focus (a bare scope): start at the first item.
    if (node is FocusScopeNode) {
      return node.nextFocus() ? KeyEventResult.handled : KeyEventResult.ignored;
    }

    final text = _editable(node);
    if (text != null) {
      // Multi-line boxes and Left / Right keep their normal text behaviour.
      if (text.maxLines != 1) return KeyEventResult.ignored;
      if (dir == TraversalDirection.left || dir == TraversalDirection.right) return KeyEventResult.ignored;
      final moved = forward ? node.nextFocus() : node.previousFocus();
      return moved ? KeyEventResult.handled : KeyEventResult.ignored;
    }

    // Buttons, tiles, switches: move that way, else in reading order.
    if (node.focusInDirection(dir)) return KeyEventResult.handled;
    final moved = forward ? node.nextFocus() : node.previousFocus();
    return moved ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) => handle(event),
      child: child,
    );
  }
}
