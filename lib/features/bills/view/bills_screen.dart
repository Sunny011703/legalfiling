import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/bills/view_model/bills_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BillsViewModel>().getInvoiceApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "InVoices",
            subtitle: "",
            height: 84.h,
          ),
          Expanded(
            child: Consumer<BillsViewModel>(
              builder: (context, billsProvider, _) {
                final invoices = billsProvider.getInvoice?.data ?? [];

                if (billsProvider.isLoading) {
                  return Center(
                    child: SizedBox(
                      width: 18.w,
                      height: 18.w,
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: invoices.length,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final invoice = invoices[index];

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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top row: Invoice # pill + Date
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: CustomText(
                                  text: "#${invoice.invoiceNumber ?? ''}",
                                  color: AppColors.primary,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              CustomText(
                                text: billsProvider.formatInvoiceDate(invoice.createdAt),
                                color: AppColors.textGrey,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),

                          Divider(height: 1,  color: Colors.grey.shade200,),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Icon(
                                Icons.business_outlined,
                                size: 14.sp,
                                color: AppColors.textGrey,
                              ),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: CustomText(
                                  text: invoice.company?.name ?? '',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.person_outline,
                                      size: 14.sp,
                                      color: AppColors.textGrey,
                                    ),
                                    SizedBox(width: 6.w),
                                    Expanded(
                                      child: CustomText(
                                        text: invoice.customer?.name ?? '',
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: CustomText(
                                  text: "₹${invoice.totalAmount?.toStringAsFixed(2) ?? '0.00'}",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.email_outlined,
                                      size: 12.sp,
                                      color: AppColors.textGrey,
                                    ),
                                    SizedBox(width: 4.w),
                                    Expanded(
                                      child: CustomText(
                                        text: invoice.customer?.email ?? '',
                                        fontSize: 12.sp,
                                        color: AppColors.textGray,
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.phone_outlined,
                                      size: 12.sp,
                                      color: AppColors.textGrey,
                                    ),
                                    SizedBox(width: 4.w),
                                    Expanded(
                                      child: CustomText(
                                        text: invoice.customer?.phone ?? '',
                                        fontSize: 12.sp,
                                        color: AppColors.textGray,
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),

                          // Divider
                          Divider(
                            color: Colors.grey.shade200,
                            height: 1,
                            thickness: 0.5,
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                },
                                child: Container(
                                  height: 30.h,
                                  width: 30.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Icon(
                                    Iconsax.eye,
                                    size: 14.sp,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              GestureDetector(
                                onTap: () {
                                  // Print invoice action
                                },
                                child: Container(
                                  height: 30.h,
                                  width: 30.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Icon(
                                    Iconsax.printer,
                                    size: 14.sp,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              GestureDetector(
                                onTap: () {
                                  // Delete invoice action
                                },
                                child: Container(
                                  height: 30.h,
                                  width: 30.h,
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.08),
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
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 10.h,
          ),
          child: CustomButton(
            text: "Create Invoice",
            onPressed: () {
              context.push(RouteNames.createInvoice);
            },
          ),
        ),
      ),
    );
  }
}