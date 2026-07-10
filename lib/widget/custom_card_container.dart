import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legalfiling/core/utils/app_colors.dart';

class CustomCardContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final Color? color;
  final Color? borderColor;
  final double? borderWidth;

  const CustomCardContainer({
    super.key,
    required this.child,
    this.margin,
    this.padding,
    this.height,
    this.color,
    this.borderColor,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: height,
      margin: margin ?? EdgeInsets.symmetric(vertical: 6.h),
      padding: padding ?? EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color ??
            (isDark
                ? AppColors.black.withOpacity(0.0)
                : AppColors.white),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: borderColor ??
              (isDark
                  ? Colors.white.withOpacity(0.08)
                  : Colors.grey.withOpacity(0.15)),
          width: borderWidth ?? 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? AppColors.black54.withOpacity(0.35)
                : AppColors.primary.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}