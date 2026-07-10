import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:legalfiling/core/network/token_service.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/my_app.dart';

final GlobalKey<ScaffoldState> navGlobalKey = GlobalKey<ScaffoldState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  await MySharedPreferences.init();

  // Initialize Hive boxes
  await Hive.initFlutter();
  await Hive.openBox('appBox');
  await Hive.openBox('userBox');
  await Hive.openBox('profileBox');
  await Hive.openBox('authBox');

  // Load environment variables
  await dotenv.load(fileName: ".env");

  // ✅ Load tokens FIRST before running app
  await initToken();

  // Set orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const MyApp());
}

Future<void> initToken() async {
  try {
    // Load tokens from SharedPreferences
    final accessToken = await MySharedPreferences.getToken();
    final refreshToken = await MySharedPreferences.getRefreshToken();

    // Set tokens in TokenService
    TokenService.accessToken = accessToken.isNotEmpty ? accessToken : null;
    TokenService.refreshToken = refreshToken.isNotEmpty ? refreshToken : null;

    print("✅ Tokens loaded successfully");
    print("Access Token exists: ${TokenService.accessToken != null}");
    print("Refresh Token exists: ${TokenService.refreshToken != null}");

    // ✅ Optional: Check if token is expired and refresh immediately
    if (TokenService.accessToken != null) {
      // You can add token expiry check here if needed
      print("✅ User is already logged in");
    } else {
      print("⚠️ No tokens found, user needs to login");
    }
  } catch (e) {
    print("❌ Error loading tokens: $e");
    TokenService.accessToken = null;
    TokenService.refreshToken = null;
  }
}