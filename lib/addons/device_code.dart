import 'dart:convert';

import 'package:crypto/crypto.dart' as hash;

import 'package:crizavoise/licensing/machine_id.dart';

/// This computer's code for add-on keys locked to one PC ("XXXXX-XXXXX"): a short hash of the operating system's
/// machine ID, so the ID itself is never shown or sent. Must match shared/device.js in the add-ons, which works the
/// same code out on its own (the add-on, not the app, enforces the lock).
const _alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';

String deviceCodeFromMachineId(String id) {
  final digest = hash.sha256.convert(utf8.encode('crizavoise-addon-device:${id.trim().toLowerCase()}')).bytes;
  var bits = 0, value = 0;
  final out = StringBuffer();
  for (final byte in digest) {
    value = (value << 8) | byte;
    bits += 8;
    while (bits >= 5 && out.length < 10) {
      out.write(_alphabet[(value >> (bits - 5)) & 31]);
      bits -= 5;
    }
    if (out.length >= 10) break;
    value &= (1 << bits) - 1;
  }
  final s = out.toString();
  return '${s.substring(0, 5)}-${s.substring(5, 10)}';
}

/// "7kq2m x9d4p" -> "7KQ2M-X9D4P" (O read as 0, I and L as 1).
String normalizeDeviceCode(String c) {
  final s = c.toUpperCase().replaceAll(RegExp(r'[^0-9A-Z]'), '').replaceAll('O', '0').replaceAll(RegExp('[IL]'), '1');
  return s.length == 10 ? '${s.substring(0, 5)}-${s.substring(5)}' : s;
}

String? _cached;

/// This computer's code, or null when the machine ID can't be read.
Future<String?> thisDeviceCode() async {
  if (_cached != null) return _cached;
  final id = await MachineId.read();
  return _cached = id == null || id.isEmpty ? null : deviceCodeFromMachineId(id);
}
