import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/dialog/confirm_dialog.dart';
import 'package:legalfiling/core/helper/widget_helper/dash_board_card.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/home/view_model/home_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class LoginWithMainHomeScreen extends StatefulWidget {
  const LoginWithMainHomeScreen({super.key});

  @override
  State<LoginWithMainHomeScreen> createState() =>
      _LoginWithMainHomeScreenState();
}

class _LoginWithMainHomeScreenState extends State<LoginWithMainHomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () {
        context.read<HomeDashBoardViewModel>().getDashBoardApi(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            title: "Fattura Book",
            subtitle: "Create and manage invoices professionally",
            showNotification: true,
            onNotificationTap: () async {
              bool? confirmed = await ConfirmDialog.show(
                context: context,
                title: "Logout Account",
                message: "Are you sure you want to logout?",
                confirmText: "Logout",
                cancelText: "Cancel",
                icon: Iconsax.logout,
                iconColor: Colors.red,
                confirmColor: Colors.red,
              );

              if (confirmed == true) {
                await MySharedPreferences.clearSession();

                if (context.mounted) {
                  context.go(RouteNames.login);
                }
              }
            },
          ),
          Expanded(
            child:
                Consumer<HomeDashBoardViewModel>(builder: (context, homeVM, _) {
              final dashboard = homeVM.getDashBoard;
              if (homeVM.isLoading) {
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
              return Transform.translate(
                offset: Offset(0, -60),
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
                    padding:
                        EdgeInsets.only(top: 10.h, left: 10.w, right: 10.w),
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
                          child: Row(
                            children: [
                              Expanded(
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
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  context.push(RouteNames.profile);
                                },
                                child: Container(
                                  height: 60.h,
                                  width: 60.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                    image: const DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?img=12",
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(height: 10.h),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child:  DashBoardCard.buildStatCard(
                        //         title: "Invoices",
                        //         value: "128",
                        //         icon: Iconsax.document,
                        //         color: Colors.blue,
                        //       ),
                        //     ),
                        //     SizedBox(width: 10.w),
                        //     Expanded(
                        //       child:  DashBoardCard.buildStatCard(
                        //         title: "Paid",
                        //         value: "92",
                        //         icon: Iconsax.tick_circle,
                        //         color: Colors.green,
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        // SizedBox(height: 10.h),

                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: DashBoardCard.buildStatCard(
                        //         title: "Pending",
                        //         value: "26",
                        //         icon: Iconsax.clock,
                        //         color: Colors.orange,
                        //       ),
                        //     ),
                        //     SizedBox(width: 10.w),
                        //     Expanded(
                        //       child: DashBoardCard.buildStatCard(
                        //         title: "Revenue",
                        //         value: "₹1.2L",
                        //         icon: Iconsax.wallet_2,
                        //         color: Colors.purple,
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        SizedBox(height: 15.h),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: CustomText(
                            text: "Quick Actions",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: DashBoardCard.dashboardCard(
                                      title: "Companies",
                                      subtitle: "Manage billing companies",
                                      textCount: dashboard?.data?.totalCompanies
                                              ?.toInt()
                                              .toString() ??
                                          '0',
                                      icon: Iconsax.building,
                                      color: Colors.indigo,
                                      onTap: () {
                                        context.push(RouteNames.companies);
                                      }),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: DashBoardCard.dashboardCard(
                                      title: "Billing To",
                                      subtitle: "Manage billing profiles",
                                      textCount: dashboard?.data?.totalCustomers
                                              ?.toInt()
                                              .toString() ??
                                          '0',
                                      icon: Iconsax.profile_2user,
                                      color: Colors.orange,
                                      onTap: () {
                                        context.push(RouteNames.billing);
                                      }),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                Expanded(
                                  child: DashBoardCard.dashboardCard(
                                      title: "Products",
                                      subtitle: "Manage products",
                                      textCount: dashboard?.data?.totalProducts
                                              ?.toInt()
                                              .toString() ??
                                          '0',
                                      icon: Iconsax.box,
                                      color: Colors.green,
                                      onTap: () {
                                        context.push(RouteNames.products);
                                      }),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: DashBoardCard.dashboardCard(
                                      title: "Catalogs",
                                      subtitle: "Manage catalogs",
                                      textCount: dashboard?.data?.totalCatalogs
                                              ?.toInt()
                                              .toString() ??
                                          '0',
                                      icon: Iconsax.category,
                                      color: Colors.purple,
                                      onTap: () {
                                        context.push(RouteNames.catalogs);
                                      }),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                Expanded(
                                  child: DashBoardCard.dashboardCard(
                                      title: "Bills",
                                      subtitle: "Manage bills & invoices",
                                      textCount: dashboard?.data?.totalBills
                                              ?.toInt()
                                              .toString() ??
                                          '0',
                                      icon: Iconsax.receipt_item,
                                      color: Colors.redAccent,
                                      onTap: () {
                                        context.push(RouteNames.bills);
                                      }),
                                ),
                                Expanded(
                                  child: SizedBox(),
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
