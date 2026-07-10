import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class WidgetHelper{

 static Widget divider() {
    return Container(
      width: 35.w,
      height: 1,
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      color: Colors.grey.shade300,
    );
  }

 static Widget stepItem({required IconData icon, required String title, bool isActive = false}) {
   return Row(
     children: [
       Container(
         height: 34.h,
         width: 34.w,
         decoration: BoxDecoration(
           shape: BoxShape.circle,
           color: isActive
               ? AppColors.primary
               : Colors.grey.shade100,
         ),
         child: Icon(
           icon,
           size: 18.sp,
           color: isActive
               ? Colors.white
               : Colors.grey.shade600,
         ),
       ),
       SizedBox(width: 8.w),
       CustomText(text: title,
         fontSize: 12.sp,
         fontWeight: FontWeight.w600,
         color: isActive
             ? AppColors.primary
             : Colors.grey.shade700,
       ),

     ],
   );
 }

 static Widget customRadioButton({required String title, required String value, required String groupValue, required ValueChanged<String?> onChanged, Color? activeColor}) {
   return InkWell(
     onTap: () => onChanged(value),
     borderRadius: BorderRadius.circular(8),
     child: Row(
       mainAxisSize: MainAxisSize.min,
       children: [
         SizedBox(
           height: 22.h,
           width: 22.w,
           child: Radio<String>(
             value: value,
             groupValue: groupValue,
             onChanged: onChanged,
             activeColor: activeColor ?? AppColors.primary,
             materialTapTargetSize:
             MaterialTapTargetSize.shrinkWrap,
           ),
         ),

         SizedBox(width: 8.w),

         CustomText(
           text: title,
           fontSize: 12.sp,
           color: Colors.grey.shade600,
           fontWeight: FontWeight.w500,
         ),
       ],
     ),
   );
 }

}