import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class ConfirmDialog {
  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    Color confirmColor = Colors.red,
    Color cancelColor = Colors.grey,
    IconData? icon,
    Color iconColor = Colors.red,
    String? imagePath,
    Widget? imageWidget,
    double imageSize = 40}) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (imageWidget != null)
                  imageWidget
                else if (imagePath != null)
                  _buildImage(imagePath, imageSize)
                else if (icon != null)
                    Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 28.sp, color: iconColor),
                    ),
                if (imageWidget != null || imagePath != null || icon != null)
                  SizedBox(height: 10.h),

                CustomText(
                  text: title,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                CustomText(
                  text: message,
                  fontSize: 10.sp,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),

                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        height: 28.h,
                        text: cancelText,
                        isOutlined: true,
                        onPressed: () => Navigator.of(context).pop(false),
                        backgroundColor: cancelColor,
                        textColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        borderRadius: 6.r,
                      ),
                    ),
                    SizedBox(width: 8.w),

                    Expanded(
                      child: CustomButton(
                        height: 28.h,
                        text: confirmText,
                        onPressed: () => Navigator.of(context).pop(true),
                        backgroundColor: confirmColor,
                        textColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        borderRadius: 6.r,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildImage(String path, double size) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        width: size.w,
        height: size.h,
        fit: BoxFit.contain,
      );
    } else {
      return Image.asset(
        path,
        width: size.w,
        height: size.h,
        fit: BoxFit.contain,
      );
    }
  }
}