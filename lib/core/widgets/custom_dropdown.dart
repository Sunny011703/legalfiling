import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool isRequired;

  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double borderRadius;

  final bool showActions;

  // 🔥 FIX: Dynamic button text ke liye
  final String? addButtonText;
  final VoidCallback? onAddCategory;
  final Function(T value)? onEdit;
  final Function(T value)? onDelete;

  const CustomDropdown({
    super.key,
    this.labelText,
    this.hintText,
    this.value,
    required this.items,
    this.onChanged,
    this.isRequired = false,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius = 12,
    this.showActions = false,
    this.addButtonText, // 🔥 Naya parameter
    this.onAddCategory,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 🔥 FIX: Button text decide karo
    String getButtonText() {
      if (addButtonText != null && addButtonText!.isNotEmpty) {
        return addButtonText!;
      }
      // Default "Add Category"
      return "Add Category";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          RichText(
            text: TextSpan(
              text: labelText!,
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
        ],

        DropdownButtonFormField<T>(
          value: value,
          isExpanded: true,

          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },

          onChanged: onChanged,

          selectedItemBuilder: (context) {
            return items.map((item) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.value?.toString() ?? "",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              );
            }).toList();
          },

          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20.sp,
          ),

          style: TextStyle(
            fontSize: 13.sp,
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),

          items: showActions
              ? [
            DropdownMenuItem<T>(
              enabled: false,
              child: InkWell(
                onTap: onAddCategory,
                child: Container(
                  width: 140.w,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Iconsax.add,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                      SizedBox(width: 6.w),
                      CustomText(
                        text: getButtonText(), // 🔥 FIX: Dynamic text
                        color: Colors.white,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ...items.map((item) {
              return DropdownMenuItem<T>(
                value: item.value,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.value.toString(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (item.value != null) {
                          onEdit?.call(item.value as T);
                        }
                      },
                      child: Container(
                        height: 30.h,
                        width: 30.h,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          Iconsax.edit,
                          size: 16.sp,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    GestureDetector(
                      onTap: () {
                        if (item.value != null) {
                          onDelete?.call(item.value as T);
                        }
                      },
                      child: Container(
                        height: 30.h,
                        width: 30.h,
                        decoration: BoxDecoration(
                          color: AppColors.red.withOpacity(.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          Iconsax.trash,
                          size: 16.sp,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ]
              : items,

          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: fillColor ?? (isDark ? Colors.grey.shade900 : Colors.grey.shade50),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 14.h,
            ),
            border: _border(borderColor ?? (isDark ? Colors.white24 : Colors.grey.shade300)),
            enabledBorder: _border(borderColor ?? (isDark ? Colors.white24 : Colors.grey.shade300)),
            focusedBorder: _border(focusedBorderColor ?? (isDark ? Colors.white54 : Colors.grey)),
            errorBorder: _border(Colors.red),
            focusedErrorBorder: _border(Colors.red),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(
        color: color,
        width: 1,
      ),
    );
  }
}