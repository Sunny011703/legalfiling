import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:legalfiling/widget/custom_uploadBox.dart';

class GenerateBillScreen extends StatefulWidget {
  const GenerateBillScreen({super.key});

  @override
  State<GenerateBillScreen> createState() => _GenerateBillScreenState();
}

class _GenerateBillScreenState extends State<GenerateBillScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            height: 130.h,
            isBack: true,
            title: "Create Company",
            subtitle: "Create and manage invoices professionally",
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -55),
              child: Padding(
                padding:EdgeInsets.symmetric(horizontal: 10.r),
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
                            text: "Company Details",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                          CustomText(text: "Step 2/5",color: AppColors.primary,)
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
                              CustomTextField(
                                labelText: "COMPANY NAME",
                                hintText: "Enter Company Name",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "EMAIL",
                                hintText: "Enter email Id",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "PHONE",
                                hintText: "Enter phone number",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "GST",
                                hintText: "Enter GST number",
                                isRequired: false,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "PAN",
                                hintText: "Enter email Id",
                                isRequired: false,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "WEBSITE",
                                hintText: "https://www.example.com",
                                isRequired: false,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "ADDRESS",
                                hintText: "Enter company address",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "POSTAL CODE",
                                hintText: "Enter postal code",
                                isRequired: false,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "COUNTRY",
                                hintText: "Enter country",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),

                              CustomTextField(
                                labelText: "STATE",
                                  hintText: "Enter state",
                                isRequired: true,
                              ),

                              SizedBox(height: 10.h),
                              CustomTextField(
                                labelText: "CITY",
                                hintText: "Enter city",
                                isRequired: true,
                              ),
                              SizedBox(height: 15.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomUploadBox(
                                      title: "COMPANY LOGO",
                                      isRequired: true,
                                      subTitle: "PNG, JPG up to 5 MB",
                                      onTap: () {
                                        // image picker
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: CustomUploadBox(
                                      title: "SIGNATURE IMAGE",
                                      isRequired: true,
                                      subTitle: "PNG, JPG up to 5 MB",
                                      onTap: () {
                                        // image picker
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                              CustomButton(text: "Continue", onPressed: (){
                                context.push(RouteNames.billDetails);
                              }),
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
