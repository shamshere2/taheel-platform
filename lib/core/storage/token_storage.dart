import 'dart:convert';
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

  Future<bool> saveRole(String role) async {
    return sharedPreferences.setString('auth_role', role);
  }

  String? getRole() {
    return sharedPreferences.getString('auth_role');
  }

  int? getParentId() {
    final token = getToken();
    if (token == null) return null;
    try {
      final parts = token.split('.');
      if (parts.length < 2) return null;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decodedBytes = base64Url.decode(normalized);
      final decodedString = utf8.decode(decodedBytes);
      final map = jsonDecode(decodedString) as Map<String, dynamic>;
      final nameIdentifier = map['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier'] 
          ?? map['nameid'] 
          ?? map['sub'];
      if (nameIdentifier != null) {
        return int.tryParse(nameIdentifier.toString());
      }
    } catch (_) {}
    return null;
  }

  Future<bool> clearToken() async {
    await sharedPreferences.remove('auth_role');
    return sharedPreferences.remove('auth_token');
  }
}
