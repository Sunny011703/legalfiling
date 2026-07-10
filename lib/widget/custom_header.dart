import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isBack;
  final bool showNotification;
  final VoidCallback? onNotificationTap;
  final double height;

  const CustomHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.isBack = false,
    this.showNotification = false,
    this.onNotificationTap,
    this.height = 180,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isBack) SizedBox(height: 10.h),

            /// Header Row
            Row(
              children: [
                /// Back Button
                if (isBack)
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    borderRadius: BorderRadius.circular(50.r),
                    child: Container(
                      height: 44.h,
                      width: 44.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),

                if (isBack) SizedBox(width: 12.w),

                /// Title
                Expanded(
                  child: Align(
                    alignment: isBack ? Alignment.center : Alignment.centerLeft,
                    child: CustomText(
                      text: title,
                      color: Colors.white,
                      fontSize: isBack ? 20.sp : 24.sp,
                      fontWeight: FontWeight.bold,
                      textAlign: isBack ? TextAlign.center : TextAlign.left,
                    ),
                  ),
                ),
                if (showNotification)
                  InkWell(
                    onTap: onNotificationTap,
                    borderRadius: BorderRadius.circular(50.r),
                    child: Container(
                      height: 44.h,
                      width: 44.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Iconsax.logout,
                        color: Colors.white,
                      ),
                    ),
                  ),

                if (isBack && !showNotification) SizedBox(width: 56.w),
              ],
            ),

            if (!isBack)
              CustomText(
                text: subtitle,
                color: Colors.white70,
                fontSize: 13.sp,
              ),
          ],
        ),
      ),
    );
  }
}
