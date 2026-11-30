// Shared list keys (lib/widgets/keyboard_list.dart): Down from the search box enters the list, Up/Down move,
// Enter opens, Left/Right turn pages, Up on the first row goes back to search, Esc clears, other text boxes keep
// their arrow keys.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crizavoise/widgets/keyboard_list.dart';
import 'package:crizavoise/widgets/keyboard_nav.dart';

void main() {
  testWidgets('keyboard list: search → rows → open, pages, back to search', (tester) async {
    final rows = KeyboardListController();
    final search = FocusNode();
    final other = FocusNode();
    final opened = <int>[];
    var page = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: KeyboardList(
          controller: rows,
          itemCount: 5,
          searchFocus: search,
          onOpen: opened.add,
          onPrevPage: () => page--,
          onNextPage: () => page++,
          child: Column(children: [
            TextField(focusNode: search),
            TextField(focusNode: other),
            for (var i = 0; i < 5; i++)
              KeyboardListRow(controller: rows, index: i, child: SizedBox(height: 30, child: Text('row $i'))),
          ]),
        ),
      ),
    ));

    search.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(rows.selected, 0);
    expect(search.hasFocus, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(rows.selected, 2);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(opened, [2]);

    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    expect(rows.selected, 4);
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    expect(rows.selected, 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(page, 1);
    expect(rows.selected, isNull); // a new page starts without a highlight
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    expect(page, 0);

    // Up on the first row goes back to the search box.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(search.hasFocus, isTrue);
    expect(rows.selected, isNull);

    // Esc clears a highlight.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(rows.selected, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    expect(rows.selected, isNull);

    // Another text box keeps its own arrow keys.
    other.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(rows.selected, isNull);
    expect(other.hasFocus, isTrue);
  });

  testWidgets('keyboard list: Ctrl+F jumps to search, Ctrl+N makes a new record, even while typing', (tester) async {
    final rows = KeyboardListController();
    final search = FocusNode();
    final other = FocusNode();
    var created = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: KeyboardList(
          controller: rows,
          itemCount: 3,
          searchFocus: search,
          onNew: () => created++,
          child: Column(children: [
            TextField(focusNode: search),
            TextField(focusNode: other),
            for (var i = 0; i < 3; i++) KeyboardListRow(controller: rows, index: i, child: Text('row $i')),
          ]),
        ),
      ),
    ));
    other.requestFocus();
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(search.hasFocus, isTrue);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(created, 1);
  });

  testWidgets('key hints: badges and strips only while hints are on, buttons keep their size', (tester) async {
    KeyHints.visible.value = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const KeyHintStrip([('Enter', 'Open')]),
            KeyHint(keyLabel: 'Ctrl S', child: FilledButton(onPressed: () {}, child: const Text('Create invoice'))),
          ]),
        ),
      ),
    ));
    final size = tester.getSize(find.byType(FilledButton));
    expect(find.text('Ctrl S'), findsNothing);
    expect(find.text('Open'), findsNothing);
    KeyHints.visible.value = true;
    await tester.pump();
    expect(find.text('Ctrl S'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(tester.getSize(find.byType(FilledButton)), size, reason: 'the badge never resizes the button');
    KeyHints.visible.value = false;
  });
}
