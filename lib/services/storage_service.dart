import 'package:shared_preferences/shared_preferences.dart';

/// Thin persistence layer for onboarding, auth, and favorites keys.
class StorageService {
  StorageService._();
  static StorageService? _instance;
  static Future<StorageService> get instance async {
    _instance ??= StorageService._();
    _instance!._prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  SharedPreferences? _prefs;

  Future<bool> getBool(String key, {bool defaultValue = false}) async {
    final p = _prefs ?? await SharedPreferences.getInstance();
    return p.getBool(key) ?? defaultValue;
  }

  Future<void> setBool(String key, bool value) async {
    final p = _prefs ?? await SharedPreferences.getInstance();
    await p.setBool(key, value);
  }

  Future<List<String>> getStringList(String key) async {
    final p = _prefs ?? await SharedPreferences.getInstance();
    return p.getStringList(key) ?? [];
  }

  Future<void> setStringList(String key, List<String> value) async {
    final p = _prefs ?? await SharedPreferences.getInstance();
    await p.setStringList(key, value);
  }
}
