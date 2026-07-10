import 'package:legalfiling/core/services/session_manager.dart';

class TokenService {
  static String? _accessToken;
  static String? _refreshToken;

  static String? get accessToken => _accessToken;
  static String? get refreshToken => _refreshToken;

  static set accessToken(String? token) {
    _accessToken = token;
    if (token != null && token.isNotEmpty) {
      MySharedPreferences.saveToken(token);
      print("✅ Access token set in memory");
    }
  }

  static set refreshToken(String? token) {
    _refreshToken = token;
    if (token != null && token.isNotEmpty) {
      MySharedPreferences.saveRefreshToken(token);
      print("✅ Refresh token set in memory");
    }
  }

  static Future<void> clear() async {
    _accessToken = null;
    _refreshToken = null;
    await MySharedPreferences.clearTokens();
    print("✅ All tokens cleared");
  }

  static Future<void> loadTokens() async {
    try {
      final accessToken = await MySharedPreferences.getToken();
      final refreshToken = await MySharedPreferences.getRefreshToken();

      print("📦 Loading tokens from storage...");
      print("📦 Access token from storage: ${accessToken != null && accessToken.isNotEmpty ? "Exists (${accessToken.substring(0, accessToken.length > 20 ? 20 : accessToken.length)}...)" : "NULL"}");
      print("📦 Refresh token from storage: ${refreshToken != null && refreshToken.isNotEmpty ? "Exists (${refreshToken.substring(0, refreshToken.length > 20 ? 20 : refreshToken.length)}...)" : "NULL"}");

      _accessToken = (accessToken != null && accessToken.isNotEmpty) ? accessToken : null;
      _refreshToken = (refreshToken != null && refreshToken.isNotEmpty) ? refreshToken : null;

      print("✅ Tokens loaded - Access: ${_accessToken != null}, Refresh: ${_refreshToken != null}");
    } catch (e) {
      print("❌ Error loading tokens: $e");
      _accessToken = null;
      _refreshToken = null;
    }
  }

  static bool isLoggedIn() {
    final hasAccess = _accessToken != null && _accessToken!.isNotEmpty;
    final hasRefresh = _refreshToken != null && _refreshToken!.isNotEmpty;
    print("🔐 Login check - Access: $hasAccess, Refresh: $hasRefresh");
    return hasAccess && hasRefresh;
  }

  // ✅ Add this method to get current refresh token
  static String? getCurrentRefreshToken() {
    return _refreshToken;
  }
}