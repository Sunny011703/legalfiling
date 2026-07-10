import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class DashBoardCard {
  static Widget dashboardCard({
    required String title,
     String? textCount,
    String? subtitle,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              color.withOpacity(.04),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(.15),
              blurRadius: 8, // Reduced from 10
              offset: const Offset(0, 2), // Reduced from 3
            ),
          ],
          border: Border.all(
            color: color.withOpacity(.15),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 34.h, // Reduced from 40.h
                  width: 34.h, // Reduced from 44.h (made square)
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withOpacity(.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10.r), // Reduced from 12.r
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 16.sp, // Reduced from 20.sp
                  ),
                ),
                CustomText(text: textCount??"0",fontWeight: FontWeight.w600,fontSize: 22.sp,color: AppColors.textGray,)
              ],
            ),
            SizedBox(height: 6.h), // Added spacing between icon and text
            CustomText(
              text: title,
              fontSize: 11.sp, // Reduced from 13.sp
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
            Row(
              children: [
                Expanded(
                  child: CustomText(
                    text: subtitle ?? "Tap to continue",
                    fontSize: 9.sp, // Reduced from 10.sp
                    color: Colors.grey.shade500,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 7.sp, // Reduced from 8.sp
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    double? progressValue,
  }) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [

          /// Icon
          Container(
            height: 50.h,
            width: 50.h,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24.sp,
            ),
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                CustomText(
                  text: value,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),

                SizedBox(height: 2.h),

                CustomText(
                  text: title,
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                if (progressValue != null) ...[
                  SizedBox(height: 8.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      minHeight: 4.h,
                      backgroundColor: color.withOpacity(.12),
                      valueColor:
                      AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),
                ],
              ],
            ),
          ),

        ],
      ),
    );
  }

  static Widget buildTrendCard({required String title, required String value, required IconData icon, required Color color, required double percentage, bool isPositive = true}) {return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 44.h,
                width: 44.h,
                decoration: BoxDecoration(
                  color: color.withOpacity(.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(icon, color: color, size: 20.sp),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: isPositive ? Colors.green.withOpacity(.1) : Colors.red.withOpacity(.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      isPositive ? Icons.trending_up : Icons.trending_down,
                      size: 10.sp,
                      color: isPositive ? Colors.green : Colors.red,
                    ),
                    SizedBox(width: 2.w),
                    CustomText(
                      text: "${percentage.abs().toStringAsFixed(0)}%",
                      fontSize: 9.sp,
                      color: isPositive ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          CustomText(
            text: value,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade800,
          ),
          SizedBox(height: 2.h),
          CustomText(
            text: title,
            fontSize: 10.sp,
            color: Colors.grey.shade500,
          ),
        ],
      ),
    );}

}