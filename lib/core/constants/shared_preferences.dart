import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsData {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _tokenKey = 'user_token';

  static Future<void> saveUserDetails({required String token}) async {
    final prefs = await SharedPreferences.getInstance();
    log("prefs instance: $prefs");

    bool isLoggedIn = token.isNotEmpty;
    bool boolSet = await prefs.setBool(_isLoggedInKey, isLoggedIn);
    log("after bool set: $boolSet");

    if (token.isNotEmpty) {
      bool stringSet = await prefs.setString(_tokenKey, token);
      log("after token set: $stringSet");
    }
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_tokenKey);
  }
}
