import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// Encryption for online backups: the file is encrypted on this computer before it leaves it, so Google Drive (and
/// Criza Labs) only ever hold unreadable bytes. Key = PBKDF2-HMAC-SHA256 of the backup password with a random salt;
/// cipher = AES-256-GCM, which also detects any change to the file.
///
/// Format: "CVBAK1" | iterations (4 bytes, big-endian) | salt (16) | nonce (12) | ciphertext | MAC (16).
class BackupCrypto {
  BackupCrypto._();

  static const _magic = 'CVBAK1';
  static const iterations = 120000;

  static Future<SecretKey> _key(String password, List<int> salt, int rounds) => Pbkdf2(
        macAlgorithm: Hmac.sha256(),
        iterations: rounds,
        bits: 256,
      ).deriveKeyFromPassword(password: password, nonce: salt);

  static Future<Uint8List> encrypt(List<int> data, String password) async {
    final algo = AesGcm.with256bits();
    final salt = SecretKeyData.random(length: 16).bytes;
    final nonce = algo.newNonce();
    final box = await algo.encrypt(data, secretKey: await _key(password, salt, iterations), nonce: nonce);
    final out = BytesBuilder(copy: false)
      ..add(ascii.encode(_magic))
      ..add((ByteData(4)..setUint32(0, iterations)).buffer.asUint8List())
      ..add(salt)
      ..add(nonce)
      ..add(box.cipherText)
      ..add(box.mac.bytes);
    return out.toBytes();
  }

  /// The original bytes, or throws [BackupPasswordException] when the password is wrong or the file was changed.
  static Future<Uint8List> decrypt(List<int> file, String password) async {
    const head = 6 + 4 + 16 + 12;
    if (file.length < head + 16 || ascii.decode(file.sublist(0, 6), allowInvalid: true) != _magic) {
      throw const FormatException('Not a CrizaVoise backup');
    }
    final rounds = ByteData.sublistView(Uint8List.fromList(file.sublist(6, 10))).getUint32(0);
    final salt = file.sublist(10, 26);
    final nonce = file.sublist(26, 38);
    final cipher = file.sublist(head, file.length - 16);
    final mac = Mac(file.sublist(file.length - 16));
    try {
      final clear = await AesGcm.with256bits()
          .decrypt(SecretBox(cipher, nonce: nonce, mac: mac), secretKey: await _key(password, salt, rounds));
      return Uint8List.fromList(clear);
    } on SecretBoxAuthenticationError {
      throw const BackupPasswordException();
    }
  }
}

class BackupPasswordException implements Exception {
  const BackupPasswordException();
  @override
  String toString() => 'Wrong backup password, or the backup file was changed.';
}
