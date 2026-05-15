import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';

class SessionService {
  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.sessionUsernameKey);
  }

  Future<void> saveUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.sessionUsernameKey, username);
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.sessionUsernameKey);
  }
}
