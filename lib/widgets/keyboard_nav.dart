import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One single-key jump: press [key] (no Ctrl/Alt/Win/Shift) to run [run].
class KeyNavBinding {
  final LogicalKeyboardKey key;
  final String label;
  final VoidCallback run;
  const KeyNavBinding(this.key, this.label, this.run);

  /// What a hint badge shows, e.g. "N".
  String get keyLabel => key.keyLabel.toUpperCase();
}

/// Whether key hint badges are shown, remembered per user.
class KeyHints {
  KeyHints._();
  static final ValueNotifier<bool> visible = ValueNotifier(false);
  static String? _userId;

  static String _prefKey(String userId) => 'keyHints.$userId';

  static Future<void> load(String userId) async {
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      visible.value = prefs.getBool(_prefKey(userId)) ?? false;
    } catch (_) {
      visible.value = false;
    }
  }

  static Future<void> toggle() async {
    visible.value = !visible.value;
    final id = _userId;
    if (id == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey(id), visible.value);
    } catch (_) {}
  }
}

/// True when the focused widget takes typed text (a text box, search field,
/// number field). Single keys must type there, never navigate.
bool isTypingFocused([FocusNode? node]) {
  final ctx = (node ?? FocusManager.instance.primaryFocus)?.context;
  if (ctx == null) return false;
  return ctx.widget is EditableText ||
      ctx.findAncestorWidgetOfExactType<EditableText>() != null;
}

/// True when focus sits inside an open menu or dropdown that is not its own
/// route (MenuAnchor, DropdownMenu): arrow keys and Esc belong to it.
bool _isMenuFocused(FocusNode? node) {
  final ctx = node?.context;
  if (ctx == null) return false;
  return ctx.findAncestorWidgetOfExactType<MenuAnchor>() != null ||
      ctx.findAncestorWidgetOfExactType<DropdownMenu>() != null;
}

bool _modifierHeld() {
  final k = HardwareKeyboard.instance;
  return k.isControlPressed || k.isAltPressed || k.isMetaPressed;
}

/// Tally-style keyboard navigation for the main window.
///
/// - A single letter jumps to a screen or action, but only when no text box,
///   menu or dialog has focus. While typing, keys type normally.
/// - Esc in a text box first leaves the box; the next Esc calls [onBack].
/// - `?` or F1 calls [onShowKeys]. Ctrl shortcuts are left alone.
///
/// Events arrive two ways: bubbling up from a focused widget inside [child]
/// (inner widgets such as a search dropdown get the key first), or, when
/// nothing inside has focus, from a HardwareKeyboard fallback that only acts
/// while this route is on top.
class KeyboardNav extends StatefulWidget {
  final List<KeyNavBinding> bindings;
  final VoidCallback onBack;
  final VoidCallback onShowKeys;
  final FocusNode focusNode;
  final Widget child;

  const KeyboardNav({
    super.key,
    required this.bindings,
    required this.onBack,
    required this.onShowKeys,
    required this.focusNode,
    required this.child,
  });

  @override
  State<KeyboardNav> createState() => _KeyboardNavState();
}

class _KeyboardNavState extends State<KeyboardNav> {
  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_fallback);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_fallback);
    super.dispose();
  }

  bool get _routeOnTop => ModalRoute.of(context)?.isCurrent ?? true;

  /// Only when focus is nowhere in particular (a bare scope), so it never
  /// doubles up with the bubbling path or acts for another window/route.
  bool _fallback(KeyEvent event) {
    if (!mounted || widget.focusNode.hasFocus || !_routeOnTop) return false;
    final focus = FocusManager.instance.primaryFocus;
    if (focus != null && focus is! FocusScopeNode) return false;
    final result = _handle(event, focus);
    if (result == KeyEventResult.handled && !widget.focusNode.hasFocus) {
      widget.focusNode.requestFocus();
    }
    return result == KeyEventResult.handled;
  }

  KeyEventResult _handle(KeyEvent event, FocusNode? focus) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (_modifierHeld()) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.escape) {
      if (isTypingFocused(focus)) {
        _leaveField(focus!);
        return KeyEventResult.handled;
      }
      if (_isMenuFocused(focus)) return KeyEventResult.ignored;
      widget.onBack();
      return KeyEventResult.handled;
    }

    if (isTypingFocused(focus) || _isMenuFocused(focus)) {
      return KeyEventResult.ignored;
    }

    if (key == LogicalKeyboardKey.f1 || event.character == '?') {
      widget.onShowKeys();
      return KeyEventResult.handled;
    }
    if (HardwareKeyboard.instance.isShiftPressed) return KeyEventResult.ignored;

    for (final b in widget.bindings) {
      if (b.key == key) {
        b.run();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  /// Moves focus out of the text box to the nearest plain parent node, so
  /// keys keep bubbling through the same screen (and its Ctrl shortcuts).
  void _leaveField(FocusNode field) {
    FocusNode? target = field.parent;
    while (target != null &&
        (target is FocusScopeNode ||
            !target.canRequestFocus ||
            isTypingFocused(target))) {
      target = target.parent;
    }
    (target ?? widget.focusNode).requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: (node, event) =>
          _handle(event, FocusManager.instance.primaryFocus),
      child: widget.child,
    );
  }
}

/// A small key badge on top of [child] while key hints are switched on.
class KeyHint extends StatelessWidget {
  final String? keyLabel;
  final Widget child;
  final Alignment alignment;
  final EdgeInsetsGeometry padding;

  /// true: the cap sits on the top edge, half outside, so it never covers a
  /// button's label. Default: on for chord keys ("Ctrl S", "F3") on buttons,
  /// off for single letters (sidebar, dashboard tiles: inside the corner) and
  /// wherever an [alignment] or [padding] is given (inside a text box).
  final bool? onEdge;

  const KeyHint({
    super.key,
    required this.keyLabel,
    required this.child,
    this.alignment = Alignment.topRight,
    this.padding = const EdgeInsets.all(5),
    this.onEdge,
  });

  @override
  Widget build(BuildContext context) {
    if (keyLabel == null) return child;
    final edge = onEdge ??
        (keyLabel!.length > 1 &&
            alignment == Alignment.topRight &&
            padding == const EdgeInsets.all(5));
    return ValueListenableBuilder<bool>(
      valueListenable: KeyHints.visible,
      child: child,
      builder: (context, show, child) {
        if (!show) return child!;
        final cap = IgnorePointer(child: ExcludeSemantics(child: KeyCap(keyLabel!)));
        // passthrough: the wrapped widget keeps exactly its own size (a loose
        // Stack made tiles shrink to their text when hints were on).
        return Stack(
          fit: StackFit.passthrough,
          clipBehavior: edge ? Clip.none : Clip.hardEdge,
          children: [
            child!,
            if (edge)
              Positioned(top: -10, right: 8, child: cap)
            else
              Positioned.fill(
                child: Padding(
                  padding: padding,
                  child: Align(alignment: alignment, child: cap),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// A keyboard key drawn as a small cap ("N", "Esc", "Ctrl + Q").
class KeyCap extends StatelessWidget {
  final String label;
  const KeyCap(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 20),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: scheme.inverseSurface,
        borderRadius: BorderRadius.circular(CvRadius.sm),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: scheme.onInverseSurface,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
      ),
    );
  }
}

/// The "?" / F1 list: every single key, then the Ctrl shortcuts.
Future<void> showKeyboardKeysDialog(
  BuildContext context, {
  required List<KeyNavBinding> bindings,
  required List<(String, String)> ctrlShortcuts,
}) {
  final l10n = AppLocalizations.of(context)!;
  final rows = <(String, String)>[
    for (final b in bindings) (b.keyLabel, b.label),
    ('Esc', l10n.keyNavBack),
    ('? / F1', l10n.keyNavShowKeys),
    ...ctrlShortcuts,
  ];
  return showDialog<void>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      final scheme = theme.colorScheme;
      final small = theme.textTheme.bodySmall;
      // A compact two-column sheet: key cap + label, no big card around it.
      return Dialog(
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820, maxHeight: 600),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 8, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.keyboard_outlined,
                        size: 18, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(l10n.keyNavKeysTitle,
                          style: theme.textTheme.titleSmall),
                    ),
                    IconButton(
                      tooltip:
                          MaterialLocalizations.of(context).closeButtonLabel,
                      visualDensity: VisualDensity.compact,
                      iconSize: 18,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8, bottom: 8),
                  child: Text(l10n.keyNavHelpNote,
                      style: small?.copyWith(color: scheme.onSurfaceVariant)),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    child: LayoutBuilder(builder: (context, c) {
                      final cols = c.maxWidth >= 660
                          ? 3
                          : c.maxWidth >= 440
                              ? 2
                              : 1;
                      final colW = (c.maxWidth - (cols - 1) * 12) / cols;
                      return Wrap(
                        spacing: 12,
                        children: [
                          for (final (k, label) in rows)
                            SizedBox(
                              width: colW,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 3),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 84,
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: KeyCap(k),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(label,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                  fontSize: 13,
                                                  color: scheme.onSurface)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// A row of keys and what they do (`[KeyCap] label`), shown only while key
/// hints are on. For keys that have no single button: list moves, bill lines.
class KeyHintStrip extends StatelessWidget {
  final List<(String, String)> items;
  final EdgeInsetsGeometry padding;
  const KeyHintStrip(this.items,
      {super.key, this.padding = const EdgeInsets.only(bottom: 10)});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return ValueListenableBuilder<bool>(
      valueListenable: KeyHints.visible,
      builder: (context, show, _) => !show
          ? const SizedBox.shrink()
          : ExcludeSemantics(
              child: Padding(
                padding: padding,
                child: Wrap(
                  spacing: 16,
                  runSpacing: 6,
                  children: [
                    for (final (k, label) in items)
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        KeyCap(k),
                        const SizedBox(width: 6),
                        Text(label,
                            style: TextStyle(fontSize: 12.5, color: muted)),
                      ]),
                  ],
                ),
              ),
            ),
    );
  }
}
