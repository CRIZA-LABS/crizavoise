// First run: Create account -> recovery code -> Continue must leave the
// recovery code screen. In 1.0.0 Continue did nothing: it read providers
// through the create-account screen's `ref`, which was already disposed by the
// pushReplacement, so the person was stuck on the recovery code screen.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:crizavoise/database/database_helper.dart';
import 'package:crizavoise/database/recovery_code_service.dart';
import 'package:crizavoise/database/user_service.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/providers/sqlite_repository_overrides.dart';
import 'package:crizavoise/screens/auth/create_account_screen.dart';
import 'package:crizavoise/screens/auth/recovery_code_screen.dart';
import 'package:crizavoise/screens/onboarding/onboarding_screen.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late Database db;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = await openDatabase(
      inMemoryDatabasePath,
      version: DatabaseHelper().dbVersion,
      onCreate: (db, v) => DatabaseHelper().createDbForTest(db, v),
    );
    DatabaseHelper.setTestDatabase(db);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  // sqflite_ffi works on a real isolate, so let real time pass between pumps.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('Continue on the recovery code screen opens the setup wizard', (tester) async {
    tester.view.physicalSize = const Size(1366, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final admin = (await tester.runAsync(() => UserService.getUserByUsername('admin')))!;
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CreateAccountScreen(defaultAdmin: admin),
      ),
    ));
    await settle(tester);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'owner');
    await tester.enterText(fields.at(1), 'shop-pass-123');
    await tester.enterText(fields.at(2), 'shop-pass-123');
    await tester.tap(find.text('Create account').last);
    await settle(tester);

    expect(find.byType(RecoveryCodeScreen), findsOneWidget);
    expect(await tester.runAsync(() => RecoveryCodeService.hasCode(admin.id)), isTrue);

    await tester.tap(find.text("I've saved my recovery code"));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
    await settle(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(RecoveryCodeScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
