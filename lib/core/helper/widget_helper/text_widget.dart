import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';

class TextWidget {

 static Widget invoiceRow({required String title, required String sku,required String hsn, required String qty, required String price, required String total}) {
    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: title,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: "SKU: $sku  HSN: $hsn",
                  fontSize: 11.sp,
                  color: Colors.grey,
                ),
              ],
            ),
          ),

          Expanded(
            child: Center(
              child: CustomText(text: qty),
            ),
          ),

          Expanded(
            flex: 2,
            child: Center(
              child: CustomText(text: "₹$price"),
            ),
          ),

          Expanded(
            flex: 2,
            child: Center(
              child: CustomText(
                text: "₹$total",
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.edit),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Iconsax.trash,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

 static Widget amountRow({required String title, required String value, bool isBold = false, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: title,
          fontWeight:
          isBold ? FontWeight.bold : FontWeight.w500,
        ),
        CustomText(
          text: value,
          color: valueColor,
          fontWeight:
          isBold ? FontWeight.bold : FontWeight.w600,
        ),
      ],
    );
  }

}