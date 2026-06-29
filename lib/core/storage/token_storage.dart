import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  final SharedPreferences sharedPreferences;

  TokenStorage(this.sharedPreferences);

  Future<bool> saveToken(String token) async {
    return sharedPreferences.setString('auth_token', token);
  }

  String? getToken() {
    return sharedPreferences.getString('auth_token');
  }

  Future<bool> clearToken() async {
    return sharedPreferences.remove('auth_token');
  }
}
