import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/dash_board_card.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Column(
        children: [
          CustomHeader(
            title: "Legalfiling",
            subtitle: "Create and manage invoices professionally",
          ),


          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -70),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.r),
                    topRight: Radius.circular(30.r),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 10.h, left: 10.w, right: 10.w),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary,
                              AppColors.primary.withOpacity(.7),
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Welcome Back 👋",
                              color: Colors.white,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: 8.h),
                            CustomText(
                              text:
                              "Manage invoices, clients and payments easily.",
                              color: Colors.white70,
                              fontSize: 12.sp,
                            ),
                            SizedBox(height: 15.h),

                            InkWell(
                              onTap: (){
                                context.push(RouteNames.invoiceTemplate);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15.w,
                                  vertical: 10.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Iconsax.add_circle,
                                      color: AppColors.primary,
                                      size: 20.sp,
                                    ),
                                    SizedBox(width: 8.w),
                                    CustomText(
                                      text: "Create Invoice",
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Expanded(
                            child:  DashBoardCard.buildStatCard(
                              title: "Invoices",
                              value: "128",
                              icon: Iconsax.document,
                              color: Colors.blue,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child:  DashBoardCard.buildStatCard(
                              title: "Paid",
                              value: "92",
                              icon: Iconsax.tick_circle,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10.h),

                      Row(
                        children: [
                          Expanded(
                            child:  DashBoardCard.buildStatCard(
                              title: "Pending",
                              value: "26",
                              icon: Iconsax.clock,
                              color: Colors.orange,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child:  DashBoardCard.buildStatCard(
                              title: "Revenue",
                              value: "₹1.2L",
                              icon: Iconsax.wallet_2,
                              color: Colors.purple,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 25.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: CustomText(
                          text: "Quick Actions",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      GridView.count(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.8,
                        children: [
                          DashBoardCard.dashboardCard(
                            title: "Create Invoice",
                            icon: Iconsax.document_text,
                            color: Colors.blue,
                          ),
                          DashBoardCard.dashboardCard(
                            title: "Clients",
                            icon: Iconsax.profile_2user,
                            color: Colors.orange,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



