import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'local_keys.dart';

class UserCache {
  Future<void> saveUser(
    Map<String, dynamic> user,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      LocalKeys.user,
      jsonEncode(user),
    );
  }

  Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(
      LocalKeys.user,
    );

    if (data == null) {
      return null;
    }

    return jsonDecode(data);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(LocalKeys.user);

    await prefs.remove(LocalKeys.token);
  }
}