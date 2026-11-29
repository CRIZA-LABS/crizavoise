// Computer codes for add-on keys locked to one PC. The add-ons work the same code out on their own
// (crizavoise-addons/shared/device.js), so both must give the same answer for the same machine ID.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:crizavoise/addons/device_code.dart';

void main() {
  test('same code as the add-ons for a known machine ID', () {
    // node -e "console.log(require('./shared/device').codeFromMachineId('6F9619FF-8B86-D011-B42D-00C04FC964FF'))"
    expect(deviceCodeFromMachineId('6F9619FF-8B86-D011-B42D-00C04FC964FF'), 'DRQPQ-JQ2T6');
    expect(deviceCodeFromMachineId(' 6f9619ff-8b86-d011-b42d-00c04fc964ff '), 'DRQPQ-JQ2T6'); // case and spaces
  });

  test('codes are normalised like the key tool does', () {
    expect(normalizeDeviceCode('ar7jw ycmed'), 'AR7JW-YCMED');
    expect(normalizeDeviceCode('ARIJW-YCMOD'), 'AR1JW-YCM0D');
  });

  // EXPECT_DEVICE_CODE=<code printed by: node -e "console.log(require('./shared/device').deviceCode())">
  test('this computer: the app and the add-on agree', () async {
    expect(await thisDeviceCode(), Platform.environment['EXPECT_DEVICE_CODE']);
  }, skip: Platform.environment['EXPECT_DEVICE_CODE'] == null ? 'set EXPECT_DEVICE_CODE to compare with the add-on' : false);
}
