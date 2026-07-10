import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/theme/view_model/theme_view_model.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/auth/view_model/auth_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final loginVM=context.watch<AuthViewModel>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  borderRadius: BorderRadius.circular(30.r),
                  onTap: () {
                    context.push(RouteNames.home);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(.08),
                      borderRadius: BorderRadius.circular(30.r),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(.2),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          text: "Skip",
                          fontSize: 14.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 16.sp,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              CustomText(
                text: "Welcome Back",
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                color: isDark
                    ? AppColors.white
                    : AppColors.black,
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: "Login to continue",
                fontSize: 14.sp,
                color: Colors.grey,
              ),
              SizedBox(height: 40.h),
              CustomCardContainer(
                padding: EdgeInsets.all(20.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Email",
                      fontSize: 14.sp,
                      color: isDark
                          ? AppColors.white
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: loginVM.emailController,
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 20.h),
                    CustomText(
                      text: "Password",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: loginVM.passwordController,
                      hintText: 'Enter your password',
                      obscureText: true,
                      isPassword: true,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 28.h),
                    CustomButton(
                      isLoading: loginVM.isLoading,
                        text: "Login", onPressed: (){
                      loginVM.loginApi(context);
                    }),
                    SizedBox(height: 15.h),
                    Align(
                      alignment: Alignment.topRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                            text: "Don't have an account? ",
                            fontSize: 14.sp,
                            color: AppColors.grey,
                          ),

                          InkWell(
                            onTap: () {
                              context.push(RouteNames.register);
                            },
                            child: CustomText(
                              text: "Register",
                              fontSize: 14.sp,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primary,
                              decorationThickness: 2,
                            ),
                          ),
                        ],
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