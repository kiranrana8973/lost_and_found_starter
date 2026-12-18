import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const _tokenKey = 'access_token';

  final _prefs = SharedPreferencesAsync();

  Future<void> saveToken(String token) => _prefs.setString(_tokenKey, token);

  Future<String?> getToken() => _prefs.getString(_tokenKey);

  Future<void> clearToken() => _prefs.remove(_tokenKey);
}
