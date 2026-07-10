import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/dialog/confirm_dialog.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/billing/view_model/billing_to_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BillingToViewModel>().getBillingToApi(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "Billing To",
            subtitle: "",
            height: 84.h,
          ),
          Expanded(
            child: Consumer<BillingToViewModel>(
              builder: (context,billingVM,_){
                final getBilling=billingVM.getBilling?.data??[];

                if (billingVM.isLoading) {
                  return Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                }
                if(getBilling.isEmpty){
                  return Center(
                    child: CustomText(
                      text: "No companies found. Please create a company.",
                      fontSize: 13.sp,
                      color: Colors.grey,
                    ),
                  );
                }
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.w),
                  child: ListView.builder(
                    itemCount: getBilling.length,
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final getData=getBilling[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: Colors.grey.shade200,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.03),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 35.h,
                                  width: 35.h,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.primary,
                                        AppColors.primary.withOpacity(.7),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Icon(
                                    Icons.person_2,
                                    color: Colors.white,
                                    size: 22.sp,
                                  ),
                                ),

                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: getData.name??"",
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 2.h),
                                      CustomText(
                                        text: "CUST-${getData.id??""}",
                                        fontSize: 9.sp,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    await context.push(
                                      '${RouteNames.billDetails}?billingId=${getData.id}',
                                    );
                                  },
                                  child: Container(
                                    height: 30.h,
                                    width: 30.h,
                                    decoration: BoxDecoration(
                                      color: Colors.blue.withOpacity(.08),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      Iconsax.edit,
                                      size: 14.sp,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),

                                SizedBox(width: 6.w),
                                InkWell(
                                  onTap: () async {
                                    bool? confirmed = await ConfirmDialog.show(
                                      context: context,
                                      title: "Delete Billing To",
                                      message: "Are you sure you want to delete this Billing To? This action cannot be undone.",
                                      confirmText: "Delete",
                                      cancelText: "Cancel",
                                      icon: Iconsax.trash,
                                      iconColor: Colors.red,
                                      confirmColor: Colors.red,
                                      // Optional: use an image instead of icon
                                      // imagePath: "assets/delete_illustration.png",
                                    );
                                    if (confirmed == true) {
                                      billingVM.deleteBillingToApi(context, billingId: getData.id??"");
                                    }
                                  },
                                  child: Container(
                                    height: 30.h,
                                    width: 30.h,
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(.08),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      Iconsax.trash,
                                      size: 14.sp,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Divider(
                              color: Colors.grey.shade200,
                              height: 1,
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.email_outlined,
                                  size: 12.sp,
                                  color: AppColors.primary,
                                ),
                                SizedBox(width: 6.w),
                                Expanded(
                                  child: CustomText(
                                    text: getData.email??"",
                                    fontSize: 11.sp,
                                    color: Colors.grey.shade700,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 6.h),

                            Row(
                              children: [
                                Icon(
                                  Icons.phone_outlined,
                                  size: 12.sp,
                                  color: Colors.green,
                                ),

                                SizedBox(width: 6.w),

                                CustomText(
                                  text:getData.phone??"",
                                  fontSize: 11.sp,
                                ),
                              ],
                            ),

                            SizedBox(height: 6.h),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 12.sp,
                                  color: Colors.orange,
                                ),

                                SizedBox(width: 6.w),

                                Expanded(
                                  child: CustomText(
                                    text: [getData.city, getData.state, getData.country,
                                    ].where((e) => e != null && e.isNotEmpty).join(", "),
                                    fontSize: 11.sp,
                                    color: Colors.grey.shade700,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );}
            ),
          )
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 10.h,
          ),
          child: CustomButton(
            text: "Create Billing To",
            onPressed: () {
              context.push(RouteNames.billDetails);
            },
          ),
        ),
      ),
    );
  }
}
