import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:cryptography/helpers.dart' show constantTimeBytesEquality;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

String normalizeEmail(String email) => email.trim().toLowerCase();

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
    return 'Masukkan alamat email yang valid.';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.length < 8 || value.trim().isEmpty) {
    return 'Gunakan minimal 8 karakter.';
  }
  return null;
}

// Jalankan perhitungan di isolate pada perangkat seluler agar UI tetap responsif.
typedef _Input = ({String password, String salt, int iterations});

Future<String> _derive(_Input input) async {
  final algorithm = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: input.iterations,
    bits: 256,
  );
  final key = await algorithm.deriveKey(
    secretKey: SecretKey(utf8.encode(input.password)),
    nonce: base64Decode(input.salt),
  );
  return base64Encode(await key.extractBytes());
}

// Akun demonstrasi lokal. Tidak ada sesi atau kata sandi asli yang disimpan.
class AuthService {
  const AuthService(this._prefs);

  final SharedPreferences _prefs;

  String _key(String email) => 'account.v1.${normalizeEmail(email)}';

  Future<bool> register(String name, String email, String password) async {
    if (name.trim().isEmpty ||
        validateEmail(email) != null ||
        validatePassword(password) != null) {
      throw ArgumentError('Data pendaftaran tidak lengkap.');
    }
    final key = _key(email);
    if (_prefs.containsKey(key)) return false;

    final random = Random.secure();
    final salt = base64Encode(List.generate(16, (_) => random.nextInt(256)));
    const iterations = 600000;
    final hash = await compute(_derive, (
      password: password,
      salt: salt,
      iterations: iterations,
    ));
    final saved = await _prefs.setString(key, jsonEncode({
      'name': name.trim(),
      'salt': salt,
      'iterations': iterations,
      'hash': hash,
    }));
    if (!saved) throw StateError('Penyimpanan akun gagal.');
    return true;
  }

  Future<bool> login(String email, String password) async {
    final raw = _prefs.getString(_key(email));
    if (raw == null) return false;
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final candidate = await compute(_derive, (
      password: password,
      salt: data['salt'] as String,
      iterations: data['iterations'] as int,
    ));
    return constantTimeBytesEquality.equals(
      base64Decode(candidate),
      base64Decode(data['hash'] as String),
    );
  }
}
