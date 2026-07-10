import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/network/token_service.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/routes/route_names.dart';

class SplashViewModel extends ChangeNotifier {

  bool isLoading = false;

  AnimationController? controller;
  late Animation<double> logoScale;
  late Animation<double> logoFade;
  late Animation<Offset> textSlide;

  Future<void> initializeApp(BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      await Future.delayed(const Duration(seconds: 2));
      await TokenService.loadTokens();
      if (!context.mounted) return;
      if (TokenService.isLoggedIn()) {
        print("✅ User is logged in, navigating to home");
        context.go(RouteNames.mainHome);
      } else {
        print("⚠️ User not logged in, navigating to login");
        context.go(RouteNames.login);
      }
    } catch (e) {
      debugPrint("Splash Error: $e");
      if (context.mounted) {
        context.go(RouteNames.login);
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void initializeAnimation(TickerProvider vsync) {
    controller?.dispose();
    controller = AnimationController(vsync: vsync, duration: const Duration(milliseconds: 2800));
    logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(CurvedAnimation(parent: controller!, curve: const Interval(0.0, 0.55, curve: Curves.elasticOut)));

    logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: controller!, curve: const Interval(0.0, 0.45, curve: Curves.easeIn)));

    textSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(CurvedAnimation(parent: controller!, curve: const Interval(0.55, 1.0, curve: Curves.easeOut,)));
    controller!.forward();
  }

  @override
  void dispose() {
    controller?.stop();
    controller?.dispose();
    controller = null;
    super.dispose();
  }
}