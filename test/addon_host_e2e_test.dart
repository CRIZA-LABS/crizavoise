// Runs the app's add-on host against a real add-on folder (private repo CRIZA-LABS/crizavoise-addons, built with
// `node tools/package.mjs whatsapp-link`). Skipped unless ADDON_DIR points at it:
//   ADDON_DIR=E:/CrizaLabs/criza-workspace/CrizaVoise/crizavoise-addons/dist/whatsapp-link flutter test test/addon_host_e2e_test.dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:crizavoise/addons/addon_host.dart';

void main() {
  final dir = Platform.environment['ADDON_DIR'];
  test('starts an add-on, reads its status and stops it', () async {
    final m = AddonManifest.read(Directory(dir!))!;
    expect(m.id, 'whatsapp-link');
    final host = AddonHost.instance;
    await host.start(m);
    expect(host.isRunning(m.id), isTrue);
    // No licence key in tests, so the add-on must stay locked and never open WhatsApp.
    final st = await host.status(m.id);
    expect(st.state, 'locked');
    expect(await host.sendWhatsApp(phoneDigits: '919999999999', caption: 'x'), 'not_ready');
    await host.stop(m.id);
    expect(host.isRunning(m.id), isFalse);
    expect((await host.status(m.id)).state, 'stopped');
  }, skip: dir == null ? 'set ADDON_DIR to run' : false, timeout: const Timeout(Duration(minutes: 1)));

  // Barcode Labels through the action protocol, with a real licence key:
  //   LABELS_DIR=.../dist/barcode-labels LABELS_KEY=CVA1... flutter test test/addon_host_e2e_test.dart
  final labelsDir = Platform.environment['LABELS_DIR'];
  final labelsKey = Platform.environment['LABELS_KEY'];
  test('runs the Barcode Labels action and gets a PDF', () async {
    final m = AddonManifest.read(Directory(labelsDir!))!;
    final host = AddonHost.instance;
    await host.start(m, licenseKeyOverride: labelsKey);
    expect((await host.status(m.id)).state, 'ready');
    final r = await host.runAction(m.id, 'print-labels', {
      'items': [
        {'name': 'Bosch Drill', 'price': 2999, 'barcode': '8901234567890'},
        {'name': 'Drill bit', 'price': 99, 'quickCode': 'DB8'},
        {'name': 'No code', 'price': 1},
      ],
      'options': {'layout': 'a4-65', 'copies': 'one', 'price': true},
      'currency': '₹',
    });
    expect(r.error, isNull);
    expect(String.fromCharCodes(r.pdf!.take(5)), '%PDF-');
    await host.stop(m.id);
    // A wrong key keeps the action locked.
    await host.start(m, licenseKeyOverride: 'CVA1.bad.key');
    expect((await host.status(m.id)).state, 'locked');
    expect((await host.runAction(m.id, 'print-labels', {'items': []})).error, 'locked');
    await host.stop(m.id);
  }, skip: labelsDir == null || labelsKey == null ? 'set LABELS_DIR and LABELS_KEY to run' : false,
      timeout: const Timeout(Duration(minutes: 1)));
}
