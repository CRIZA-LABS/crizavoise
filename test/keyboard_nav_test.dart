import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/widgets/keyboard_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<String> log;
  late FocusNode navNode;
  late FocusNode fieldNode;
  late TextEditingController text;

  Widget app() => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => KeyboardNav(
            focusNode: navNode,
            bindings: [
              KeyNavBinding(
                  LogicalKeyboardKey.keyN, 'New invoice', () => log.add('N')),
              KeyNavBinding(
                  LogicalKeyboardKey.keyC, 'Customers', () => log.add('C')),
            ],
            onBack: () => log.add('back'),
            onShowKeys: () => log.add('keys'),
            child: Scaffold(
              body: Column(
                children: [
                  TextField(focusNode: fieldNode, controller: text),
                  ElevatedButton(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => const AlertDialog(
                          content: Text('dialog'), actions: [TextField()]),
                    ),
                    child: const Text('open'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  setUp(() {
    log = [];
    navNode = FocusNode();
    fieldNode = FocusNode();
    text = TextEditingController();
  });

  testWidgets('a single key navigates when nothing is being typed',
      (tester) async {
    await tester.pumpWidget(app());
    navNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
    expect(log, ['N', 'C']);
  });

  testWidgets('also works when focus is nowhere in particular', (tester) async {
    await tester.pumpWidget(app());
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    expect(log, ['N']);
  });

  testWidgets('typing in a field never triggers navigation', (tester) async {
    await tester.pumpWidget(app());
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(fieldNode.hasFocus, isTrue);
    await tester.enterText(find.byType(TextField), 'nc');
    for (final k in [
      LogicalKeyboardKey.keyN,
      LogicalKeyboardKey.keyC,
      LogicalKeyboardKey.f1,
    ]) {
      await tester.sendKeyEvent(k);
    }
    expect(log, isEmpty);
    expect(text.text, 'nc');
    expect(fieldNode.hasFocus, isTrue);
  });

  testWidgets('Esc leaves the field first, a second Esc goes back',
      (tester) async {
    await tester.pumpWidget(app());
    await tester.tap(find.byType(TextField));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(fieldNode.hasFocus, isFalse);
    expect(log, isEmpty);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    expect(log, ['back']);
  });

  testWidgets('Ctrl + key is left alone', (tester) async {
    await tester.pumpWidget(app());
    navNode.requestFocus();
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    expect(log, isEmpty);
  });

  testWidgets('F1 shows the key list', (tester) async {
    await tester.pumpWidget(app());
    navNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    expect(log, ['keys']);
  });

  testWidgets('keys do nothing while a dialog is open', (tester) async {
    await tester.pumpWidget(app());
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    // Esc closed the dialog (Flutter's own handling), nothing navigated.
    expect(find.text('dialog'), findsNothing);
    expect(log, isEmpty);
  });

  testWidgets('hint badges follow the toggle', (tester) async {
    KeyHints.visible.value = false;
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: KeyHint(keyLabel: 'N', child: Text('New'))),
    ));
    expect(find.byType(KeyCap), findsNothing);
    KeyHints.visible.value = true;
    await tester.pump();
    expect(find.byType(KeyCap), findsOneWidget);
    KeyHints.visible.value = false;
  });
}
