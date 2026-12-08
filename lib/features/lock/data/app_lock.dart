import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLock {
  static const _hashKey = 'lock_pin_hash';
  static const _saltKey = 'lock_pin_salt';
  static const _biometricKey = 'lock_biometric';

  final SharedPreferences prefs;
  final _auth = LocalAuthentication();

  AppLock(this.prefs);

  bool get enabled => prefs.getString(_hashKey) != null;
  bool get biometric => enabled && (prefs.getBool(_biometricKey) ?? false);

  Future<void> setPin(String pin) async {
    final random = Random.secure();
    final salt = base64Encode(List.generate(16, (_) => random.nextInt(256)));
    await prefs.setString(_saltKey, salt);
    await prefs.setString(_hashKey, _hash(pin, salt));
  }

  bool verify(String pin) {
    final salt = prefs.getString(_saltKey);
    final hash = prefs.getString(_hashKey);
    return salt != null && hash != null && _hash(pin, salt) == hash;
  }

  Future<void> disable() async {
    await prefs.remove(_hashKey);
    await prefs.remove(_saltKey);
    await prefs.remove(_biometricKey);
  }

  Future<void> setBiometric(bool on) => prefs.setBool(_biometricKey, on);

  Future<bool> canUseBiometrics() async {
    try {
      return await _auth.isDeviceSupported() && await _auth.canCheckBiometrics;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
    } catch (_) {
      return false;
    }
  }

  static String _hash(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();
}
