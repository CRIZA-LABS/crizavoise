// Runs the app's add-on host against a real add-on folder (private repo CRIZA-LABS/crizavoise-addons, built with
// `node tools/package.mjs whatsapp-link`). Skipped unless ADDON_DIR points at it:
//   ADDON_DIR=E:/CrizaLabs/crizavoise-addons/dist/whatsapp-link flutter test test/addon_host_e2e_test.dart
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
}
