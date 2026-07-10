import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';


class CustomUploadBox extends StatelessWidget {
  final String title;
  final String? subTitle;
  final bool isRequired;
  final VoidCallback? onTap;
  final Widget? child;

  const CustomUploadBox({
    super.key,
    required this.title,
    this.subTitle,
    this.isRequired = false,
    this.onTap,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: title.toUpperCase(),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
            children: [
              if (isRequired)
                const TextSpan(
                  text: " *",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),

        SizedBox(height: 6.h),

        InkWell(
          borderRadius: BorderRadius.circular(18.r),
          onTap: onTap,
          child: DottedBorder(
            color: AppColors.primary,
            strokeWidth: 1.5,
            dashPattern: const [8, 4],
            borderType: BorderType.RRect,
            radius: Radius.circular(18.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                vertical: 4.h,
                horizontal: 4.w,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                color: AppColors.primary.withOpacity(0.03),
              ),
              child: child ??
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 35.h,
                        width: 65.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary.withOpacity(0.12),
                        ),
                        child: Icon(
                          Iconsax.document_upload,
                          color: AppColors.primary,
                          size: 30.sp,
                        ),
                      ),
                      SizedBox(height: 14.h),
                      CustomText(
                        text: "Upload File",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),

                      SizedBox(height: 4.h),
                      CustomText(
                        text: subTitle ?? "PNG, JPG, PDF up to 5 MB",
                        fontSize: 12.sp,
                        color: AppColors.grey,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
            ),
          ),
        ),
      ],
    );
  }
}