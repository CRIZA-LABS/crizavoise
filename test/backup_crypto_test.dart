// Online backups are encrypted on the PC: round trip, wrong password, a changed byte and a non-backup file.
import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:crizavoise/backup/backup_crypto.dart';

void main() {
  final data = List<int>.generate(200000, (i) => Random(7).nextInt(256));

  test('encrypts and decrypts back to the same bytes; output does not contain the data', () async {
    final sw = Stopwatch()..start();
    final enc = await BackupCrypto.encrypt(data, 'shop secret 2026');
    final dec = await BackupCrypto.decrypt(enc, 'shop secret 2026');
    expect(dec, data);
    expect(ascii.decode(enc.sublist(0, 6)), 'CVBAK1');
    final plain = await BackupCrypto.encrypt(utf8.encode('Patel Traders 24AAACP1234B1Z1'), 'pw');
    expect(latin1.decode(plain).contains('Patel'), isFalse);
    // ignore: avoid_print
    print('encrypt + decrypt 200 KB: ${sw.elapsedMilliseconds} ms');
  });

  test('wrong password and a changed byte are refused', () async {
    final enc = await BackupCrypto.encrypt(data, 'right');
    await expectLater(BackupCrypto.decrypt(enc, 'wrong'), throwsA(isA<BackupPasswordException>()));
    final changed = [...enc]..[enc.length - 40] ^= 1;
    await expectLater(BackupCrypto.decrypt(changed, 'right'), throwsA(isA<BackupPasswordException>()));
  });

  test('a file that is not a backup is refused', () async {
    await expectLater(BackupCrypto.decrypt(utf8.encode('SQLite format 3 ... not ours'), 'x'), throwsFormatException);
  });
}
