import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';


class EncryptionService {
static final Cipher cipher = AesGcm.with256bits();


static Future<Map<String, dynamic>> encryptBytes(Uint8List plaintext, SecretKey key) async {
final nonce = cipher.newNonce();
final secretBox = await cipher.encrypt(
plaintext,
secretKey: key,
nonce: nonce,
);
return {
'cipherText': secretBox.cipherText,
'nonce': nonce,
'mac': secretBox.mac.bytes,
};
}


// Decrypt helper (sketch)
static Future<Uint8List> decryptBytes(List<int> cipherText, List<int> nonce, SecretKey key) async {
final secretBox = SecretBox(
cipherText as Uint8List,
nonce: nonce as Uint8List,
mac: Mac.empty,
);
final clear = await cipher.decrypt(secretBox, secretKey: key);
return Uint8List.fromList(clear);
}
}