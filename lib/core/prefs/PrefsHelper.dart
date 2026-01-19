import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PrefsHelper {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  /// ----------------------------
  /// INT
  /// ----------------------------
  static Future<void> setInt(String key, int value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<int?> getInt(String key) async {
    final value = await _storage.read(key: key);
    return value == null ? null : int.tryParse(value);
  }

  /// ----------------------------
  /// STRING
  /// ----------------------------
  static Future<void> setString(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> getString(String key) async {
    return await _storage.read(key: key);
  }

  /// ----------------------------
  /// BOOL
  /// ----------------------------
  static Future<void> setBool(String key, bool value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<bool?> getBool(String key) async {
    final value = await _storage.read(key: key);
    return value == null ? null : value.toLowerCase() == 'true';
  }

  /// ----------------------------
  /// DOUBLE
  /// ----------------------------
  static Future<void> setDouble(String key, double value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<double?> getDouble(String key) async {
    final value = await _storage.read(key: key);
    return value == null ? null : double.tryParse(value);
  }

  /// ----------------------------
  /// STRING LIST (Stored as JSON)
  /// ----------------------------
  static Future<void> setStringList(String key, List<String> value) async {
    await _storage.write(key: key, value: value.join(','));
  }

  static Future<List<String>?> getStringList(String key) async {
    final value = await _storage.read(key: key);
    return value == null ? null : value.split(',');
  }

  /// ----------------------------
  /// REMOVE KEY
  /// ----------------------------
  static Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  /// ----------------------------
  /// CLEAR ALL
  /// ----------------------------
  static Future<void> clear() async {
    await _storage.deleteAll();
  }
}
