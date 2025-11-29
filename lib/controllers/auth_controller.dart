import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  static const String keyLogin = 'isLogin';
  static const String keyUsername = 'username';

  Future<bool> login(String username, String password) async {
    if (username.isNotEmpty && password.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      
      await prefs.setBool(keyLogin, true);
      await prefs.setString(keyUsername, username);
      
      return true; 
    }
    return false; 
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
  }

  Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUsername) ?? "User";
  }

  Future<bool> checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLogin) ?? false;
  }
}