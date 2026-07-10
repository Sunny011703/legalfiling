import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:provider/provider.dart';
import 'package:legalfiling/features/splash/view_model/splash_view_model.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late SplashViewModel _splashVM;  // ✅ CHANGE 1: Add this line

  @override
  void initState() {
    super.initState();
    _splashVM = SplashViewModel();  // ✅ CHANGE 2: Create instance
    _splashVM.initializeAnimation(this);  // ✅ CHANGE 3: Use instance
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _splashVM.initializeApp(context);  // ✅ CHANGE 4: Use instance
    });
  }

  @override
  void dispose() {
    _splashVM.dispose();  // ✅ CHANGE 5: Add dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF022A5E),
              Color(0xFF0A3D7A),
              Color(0xFF1357A6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -80.h,
                right: -60.w,
                child: Container(
                  width: 220.w,
                  height: 220.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.06),
                  ),
                ),
              ),
              Positioned(
                bottom: -100.h,
                left: -70.w,
                child: Container(
                  width: 250.w,
                  height: 250.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _splashVM.logoScale,  // ✅ CHANGE 6: Use _splashVM
                      child: FadeTransition(
                        opacity: _splashVM.logoFade,  // ✅ CHANGE 7: Use _splashVM
                        child: Container(
                          width: 140.w,
                          height: 140.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.gavel_rounded,
                              color: const Color(0xFF022A5E),
                              size: 75.sp,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 28.h),
                    SlideTransition(
                      position: _splashVM.textSlide,  // ✅ CHANGE 8: Use _splashVM
                      child: CustomText(
                        text: "Fattura Book",
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    FadeTransition(
                      opacity: _splashVM.logoFade,  // ✅ CHANGE 9: Use _splashVM
                      child: CustomText(
                        text: "Secure • Fast • Trusted",
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(height: 45.h),
                    FadeTransition(
                      opacity: _splashVM.logoFade,  // ✅ CHANGE 10: Use _splashVM
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 60.w),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: SizedBox(
                            height: 2.h,
                            child: const LinearProgressIndicator(
                              backgroundColor: Colors.white24,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}