import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/auth/view_model/auth_view_model.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final regVM=context.watch<AuthViewModel>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),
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
                text: "Register to continue",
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
                      text: "First Name",
                      fontSize: 14.sp,
                      color: isDark
                          ? AppColors.white
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      hintText: 'Enter your first name',
                      controller: regVM.firstNameController,
                      keyboardType: TextInputType.text,
                    ),

                    SizedBox(height: 10.h),
                    CustomText(
                      text: "Last Name",
                      fontSize: 14.sp,
                      color: isDark
                          ? AppColors.white
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      hintText: 'Enter your last name',
                      controller: regVM.lastNameController,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text: "mobile No",
                      fontSize: 14.sp,
                      color: isDark
                          ? AppColors.white
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      hintText: 'Enter your mobile no',
                      controller: regVM.mobileNoController,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text: "Email",
                      fontSize: 14.sp,
                      color: isDark
                          ? AppColors.white
                          : AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      hintText: 'Enter your email',
                      controller: regVM.emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text: "Password",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      hintText: 'Enter your password',
                      obscureText: true,
                      isPassword: true,
                      controller: regVM.passwordController,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 28.h),
                    CustomButton(
                      isLoading: regVM.isLoading,
                        text: "Register", onPressed: (){
                        regVM.registerApi(context);
                      }),
                    SizedBox(height: 15.h),
                    Align(
                      alignment: Alignment.topRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                            text: "Already have an account? ",
                            fontSize: 14.sp,
                            color: AppColors.grey,
                          ),

                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: CustomText(
                              text: "Login",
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
