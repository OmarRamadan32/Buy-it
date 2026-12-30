import 'package:api_auth_test/core/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  final Future<SharedPreferences> _sharedPreferences =
      SharedPreferences.getInstance();

  Future<String?> getAccessToken() async {
    final sharedPreferences = await _sharedPreferences;
    return sharedPreferences.getString(AppKeys.accessKey);
  }

  Future<String?> getRefreshToken() async {
    final sharedPreferences = await _sharedPreferences;
    return sharedPreferences.getString(AppKeys.refreshKey);
  }

  Future<void> saveAccessToken(String accessToken) async {
    final sharedPreferences = await _sharedPreferences;
    await sharedPreferences.setString(AppKeys.accessKey, accessToken);
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    final sharedPreferences = await _sharedPreferences;
    await sharedPreferences.setString(AppKeys.refreshKey, refreshToken);
  }

  Future<bool> hasTokens() async {
    final sharedPreferences = await _sharedPreferences;
    return sharedPreferences.getString(AppKeys.accessKey) != null;
  }

  Future<void> clearTokens() async {
    final sharedPreferences = await _sharedPreferences;
    await sharedPreferences.remove(AppKeys.accessKey);
    await sharedPreferences.remove(AppKeys.refreshKey);
  }
}
