import 'package:legalfiling/core/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MySharedPreferences {
  static SharedPreferences? _preferences;

  /// ================= INIT =================

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  /// ================= USER =================

  static Future<void> setUserId(String userId) async {
    await _preferences?.setString('user_id', userId);
  }

  static String getUserId() {
    return _preferences?.getString('user_id') ?? "";
  }

  /// ================= THEME =================

  static const String _themeKey = 'is_dark_theme';

  static Future<void> setTheme(bool isDark) async {
    await _preferences?.setBool(_themeKey, isDark);
  }

  static bool getTheme() {
    return _preferences?.getBool(_themeKey) ?? false;
  }

  /// ================= ACCESS TOKEN =================

  static Future<void> saveToken(String token) async {
    await _preferences?.setString('token', token);
    print("✅ Access token saved");
  }

  static String getToken() {
    return _preferences?.getString('token') ?? "";
  }

  static Future<String?> getAccessToken() async {
    return _preferences?.getString('token');
  }

  /// ================= COMPANY ID =================

  static Future<void> saveCompanyId(String companyId) async {
    await _preferences?.setString('companyId', companyId);
    print("✅ Company ID saved");
  }

  static String getCompanyId() {
    return _preferences?.getString('companyId') ?? "";
  }

  static Future<String?> getCompanyIdAsync() async {
    return _preferences?.getString('companyId');
  }

  static Future<void> removeCompanyId() async {
    await _preferences?.remove('companyId');
    print("✅ Company ID removed");
  }

  /// ================= REFRESH TOKEN =================

  static Future<void> saveRefreshToken(String token) async {
    await _preferences?.setString('refresh_token', token);
    print("✅ Refresh token saved");
  }

  static String getRefreshToken() {
    return _preferences?.getString('refresh_token') ?? "";
  }

  static Future<String?> getRefreshTokenAsync() async {
    return _preferences?.getString('refresh_token');
  }

  /// ================= SAVE BOTH TOKENS =================

  static Future<void> saveBothTokens(
      String accessToken,
      String refreshToken,
      ) async {
    await saveToken(accessToken);
    await saveRefreshToken(refreshToken);
    print("✅ Both tokens saved");
  }

  /// ================= GET BOTH TOKENS =================

  static Future<Map<String, String?>> getBothTokens() async {
    final accessToken = await getAccessToken();
    final refreshToken = await getRefreshTokenAsync();

    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }

  /// ================= CLEAR TOKENS =================

  static Future<void> clearTokens() async {
    await _preferences?.remove('token');
    await _preferences?.remove('refresh_token');
    print("✅ Tokens cleared");
  }

  /// ================= CHECK-IN TIME =================

  static Future<void> setCheckInTime(String time) async {
    await _preferences?.setString("checkInTime", time);
  }

  static String? getCheckInTime() {
    return _preferences?.getString("checkInTime");
  }

  static Future<void> removeCheckInTime() async {
    await _preferences?.remove("checkInTime");
  }

  /// ================= LOGIN CHECK =================

  static Future<bool> isLoggedIn() async {
    final token = getToken();
    final refreshToken = getRefreshToken();

    return token.isNotEmpty && refreshToken.isNotEmpty;
  }

  /// ================= CLEAR ALL =================

  static Future<void> clearAll() async {
    await _preferences?.clear();
    print("✅ All SharedPreferences cleared");
  }

  /// ================= CLEAR SESSION =================

  static Future<void> clearSession() async {
    await clearAll();
    await LocalStorageService.clearAll();

    print("🧹 FULL SESSION CLEARED");
  }
}