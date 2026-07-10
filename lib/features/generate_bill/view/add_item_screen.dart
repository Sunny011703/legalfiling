import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/text_widget.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {

  final List<Map<String, dynamic>> itemList = [
    {
      "name": "Sample Product",
      "sku": "077",
      "hsn": "023",
      "qty": "12",
      "price": "255",
      "tax": "8%",
      "discount": "-₹5.00",
      "total": "₹3299",
    },
    {
      "name": "Product 2",
      "sku": "111",
      "hsn": "555",
      "qty": "5",
      "price": "500",
      "tax": "18%",
      "discount": "-₹10.00",
      "total": "₹2500",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            height: 130.h,
            isBack: true,
            title: "Add New Item",
            subtitle: "Create and manage invoices professionally",
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -55),
              child: Padding(
                padding:EdgeInsets.symmetric(horizontal: 8.r),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            WidgetHelper.stepItem(
                              icon: Iconsax.document_text,
                              title: "Template",
                              isActive: true,
                            ),

                            WidgetHelper.divider(),

                            WidgetHelper.stepItem(
                              icon: Iconsax.building_3,
                              title: "Company",
                            ),

                            WidgetHelper.divider(),

                            WidgetHelper.stepItem(
                              icon: Iconsax.profile_2user,
                              title: "Billing To",
                            ),
                            WidgetHelper.divider(),

                            WidgetHelper.stepItem(
                              icon: Iconsax.menu,
                              title: "Items",
                            ),
                            WidgetHelper.divider(),
                            WidgetHelper.stepItem(
                              icon: Iconsax.eye,
                              title: "Preview",
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: "Invoice Items",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                          CustomText(text: "Step 4/5",color: AppColors.primary,)
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: SingleChildScrollView(
                        child: CustomCardContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: "Added Items",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(
                                    width: 120.w,
                                    child: CustomButton(
                                      text: "+ Add Item",
                                      onPressed: () {

                                        showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          builder: (context) {
                                            return Padding(
                                              padding: EdgeInsets.only(
                                                bottom: MediaQuery.of(context).viewInsets.bottom,
                                              ),
                                              child: Container(
                                                padding: EdgeInsets.all(20.w),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.vertical(
                                                    top: Radius.circular(25.r),
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [

                                                    Container(
                                                      width: 50.w,
                                                      height: 5.h,
                                                      decoration: BoxDecoration(
                                                        color: Colors.grey.shade300,
                                                        borderRadius: BorderRadius.circular(20.r),
                                                      ),
                                                    ),
                                                    SizedBox(height: 15.h),
                                                    CustomText(text: "Add Item", fontSize: 16.sp, fontWeight: FontWeight.w600,),

                                                    SizedBox(height: 15.h),
                                                    CustomTextField(
                                                      labelText: "Item Name",
                                                      hintText: "Enter item name",
                                                      isRequired:true,
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    CustomTextField(
                                                      labelText: "DESCRIPTION",
                                                      hintText: "Optional description",
                                                      maxLines: 4,
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "BATCH NO.",
                                                            hintText: "Enter Batch No.",
                                                            isRequired: false,
                                                          ),
                                                        ),
                                                        SizedBox(width: 5.w),
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "SKU CODE",
                                                            hintText: "Enter SKU Code",
                                                            isRequired: false,
                                                          ),
                                                        ),
                                                        SizedBox(width: 5.w),
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "HSN / SAC CODE",
                                                            hintText: "Enter HSN / SAC Code",
                                                            isRequired: false,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "QUANTITY",
                                                            hintText: "1",
                                                            isRequired: true,
                                                          ),
                                                        ),
                                                        SizedBox(width: 5.w),
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "PRICE",
                                                            hintText: "0",
                                                            isRequired: true,
                                                          ),
                                                        ),
                                                        SizedBox(width: 5.w),
                                                        Expanded(
                                                          child: CustomTextField(
                                                            labelText: "TAX %",
                                                            hintText: "0",
                                                            isRequired: true,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    Align(
                                                      alignment: Alignment.topLeft,
                                                        child: CustomText(text: "DISCOUNT", fontSize: 14.sp, fontWeight: FontWeight.w600,)),
                                                    SizedBox(height: 5.h),
                                                    Row(
                                                      children: [
                                                        Container(
                                                          height: 48,
                                                          decoration: BoxDecoration(
                                                            border: Border.all(color: Colors.grey.shade300),
                                                            borderRadius: BorderRadius.circular(8),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                width: 40,
                                                                alignment: Alignment.center,
                                                                decoration: BoxDecoration(
                                                                  color: const Color(0xFF0D6EFD),
                                                                  borderRadius: const BorderRadius.only(
                                                                    topLeft: Radius.circular(8),
                                                                    bottomLeft: Radius.circular(8),
                                                                  ),
                                                                ),
                                                                child: const Text(
                                                                  "₹",
                                                                  style: TextStyle(
                                                                    color: Colors.white,
                                                                    fontWeight: FontWeight.bold,
                                                                    fontSize: 18,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width: 40,
                                                                alignment: Alignment.center,
                                                                decoration: BoxDecoration(
                                                                  color: Colors.grey.shade100,
                                                                  border: Border(
                                                                    left: BorderSide(color: Colors.grey.shade300),
                                                                    right: BorderSide(color: Colors.grey.shade300),
                                                                  ),
                                                                ),
                                                                child: const Text(
                                                                  "%",
                                                                  style: TextStyle(
                                                                    fontWeight: FontWeight.w600,
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 150,
                                                                child: TextFormField(
                                                                  initialValue: "0",
                                                                  decoration: const InputDecoration(
                                                                    border: InputBorder.none,
                                                                    contentPadding:
                                                                    EdgeInsets.symmetric(horizontal: 12),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 20.h),
                                                    Row(
                                                      children: [
                                                        Expanded(child: CustomButton(
                                                          isOutlined: true,
                                                            textColor: AppColors.textDark,
                                                            text: "Cancel", onPressed: (){
                                                            context.pop();
                                                        })),
                                                        SizedBox(width: 10.w),
                                                        Expanded(child: CustomButton(text: "Add item", onPressed: (){})),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 15.h),

                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14.r),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 14.h,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors.primary.withOpacity(0.08),
                                            AppColors.primary.withOpacity(0.03),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(15.r),
                                          topRight: Radius.circular(15.r),
                                        ),
                                        border: Border.all(
                                          color: AppColors.primary.withOpacity(0.15),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 4,
                                            child: CustomText(
                                              text: "ITEM",
                                              fontWeight: FontWeight.w700,
                                              fontSize: 12.sp,
                                              color: AppColors.primary,
                                            ),
                                          ),

                                          Expanded(
                                            child: Center(
                                              child: CustomText(
                                                text: "QTY",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 11.sp,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: CustomText(
                                                text: "PRICE",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 11.sp,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: CustomText(
                                                text: "TAX",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 11.sp,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: CustomText(
                                                text: "DISC",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 11.sp,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Align(
                                              alignment: Alignment.centerRight,
                                              child: CustomText(
                                                text: "TOTAL",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 11.sp,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    ListView.separated(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      padding: EdgeInsets.zero,
                                      itemCount: itemList.length,
                                      separatorBuilder: (context, index) =>
                                          Divider(height: 5.h),
                                      itemBuilder: (context, index) {
                                        final item = itemList[index];
                                        return Padding(
                                          padding: EdgeInsets.all(8.r),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 4,
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: item["name"],
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                    SizedBox(height: 4.h),
                                                    CustomText(
                                                      text: "SKU:${item["sku"]}  HSN:${item["hsn"]}",
                                                      fontSize: 11.sp,
                                                      color: Colors.grey,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              Expanded(
                                                child: Center(
                                                  child: CustomText(
                                                    text: item["qty"],
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: CustomText(
                                                    text: "₹${item["price"]}",
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: CustomText(
                                                    text: item["tax"],
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: CustomText(
                                                    text: item["discount"],
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: CustomText(
                                                    text: item["total"],
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),


                                            ],
                                          ),
                                        );
                                      },
                                    ),

                                    // Divider(height: 5.h),
                                  ],
                                ),
                              ),

                              SizedBox(height: 10.h),

                              Container(
                                padding: EdgeInsets.all(15.r),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(15.r),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  children: [

                                    TextWidget.amountRow(
                                      title: "Subtotal",
                                      value: "₹53060.00",
                                    ),

                                    SizedBox(height: 10.h),

                                    TextWidget.amountRow(
                                      title: "Item Discounts",
                                      value: "-₹7.00",
                                      valueColor: Colors.green,
                                    ),

                                    SizedBox(height: 10.h),

                                    TextWidget.amountRow(
                                      title: "Tax",
                                      value: "₹4244.24",
                                    ),

                                    Divider(height: 15.h),

                                    TextWidget.amountRow(
                                      title: "Grand Total",
                                      value: "₹57297.24",
                                      isBold: true,
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "ADDITIONAL NOTES",
                                maxLines: 3,
                                hintText: "Payment terms, bank details thank you message...",
                              ),
                              SizedBox(height: 20.h),
                              CustomButton(text: "Continue", onPressed:(){}),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
