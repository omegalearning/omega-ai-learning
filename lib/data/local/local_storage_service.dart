import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  LocalStorageService._();

  static final LocalStorageService instance =
      LocalStorageService._();

  SharedPreferences? _preferences;

  Future<void> init() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    if (_preferences == null) {
      throw Exception("LocalStorageService is not initialized.");
    }

    return _preferences!;
  }

  Future<void> saveString(
    String key,
    String value,
  ) async {
    await prefs.setString(key, value);
  }

  String? getString(String key) {
    return prefs.getString(key);
  }

  Future<void> saveBool(
    String key,
    bool value,
  ) async {
    await prefs.setBool(key, value);
  }

  bool getBool(
    String key, {
    bool defaultValue = false,
  }) {
    return prefs.getBool(key) ?? defaultValue;
  }

  Future<void> saveDouble(
    String key,
    double value,
  ) async {
    await prefs.setDouble(key, value);
  }

  double getDouble(
    String key, {
    double defaultValue = 0,
  }) {
    return prefs.getDouble(key) ?? defaultValue;
  }

  Future<void> saveJson(
    String key,
    Map<String, dynamic> json,
  ) async {
    await prefs.setString(
      key,
      jsonEncode(json),
    );
  }

  Map<String, dynamic>? getJson(String key) {
    final value = prefs.getString(key);

    if (value == null) {
      return null;
    }

    return jsonDecode(value);
  }

  Future<void> remove(String key) async {
    await prefs.remove(key);
  }

  Future<void> clear() async {
    await prefs.clear();
  }
}