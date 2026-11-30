// App-wide arrow keys (lib/widgets/arrow_focus.dart): Up/Down between one-line fields, multi-line boxes keep their
// arrows, arrows move between buttons, the first arrow with nothing focused goes to the first item, and a closer
// handler (like a list) always wins.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crizavoise/widgets/arrow_focus.dart';

void main() {
  testWidgets('arrow keys move between fields and buttons', (tester) async {
    final a = FocusNode(), b = FocusNode(), notes = FocusNode(), ok = FocusNode(), cancel = FocusNode();
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => ArrowFocus(child: child!),
      home: Scaffold(
        body: Column(children: [
          TextField(focusNode: a),
          TextField(focusNode: b),
          TextField(focusNode: notes, maxLines: 3),
          Row(children: [
            FilledButton(focusNode: ok, onPressed: () {}, child: const Text('OK')),
            const SizedBox(width: 40),
            OutlinedButton(focusNode: cancel, onPressed: () {}, child: const Text('Cancel')),
          ]),
        ]),
      ),
    ));

    // Nothing focused: the first arrow lands on the first item.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(a.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(b.hasFocus, isTrue, reason: 'Down: next field');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(a.hasFocus, isTrue, reason: 'Up: previous field');

    // Left/Right stay in the text.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(a.hasFocus, isTrue);

    // A multi-line box keeps its arrows.
    notes.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(notes.hasFocus, isTrue);

    // Buttons: Right moves to the button on the right.
    ok.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(cancel.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(ok.hasFocus, isTrue);
  });

  testWidgets('a closer handler keeps its arrows', (tester) async {
    final field = FocusNode();
    var handled = 0;
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => ArrowFocus(child: child!),
      home: Scaffold(
        body: Column(children: [
          Focus(
            onKeyEvent: (n, e) {
              if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.arrowDown) {
                handled++;
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: TextField(focusNode: field),
          ),
          const TextField(),
        ]),
      ),
    ));
    field.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(handled, 1);
    expect(field.hasFocus, isTrue);
  });
}
