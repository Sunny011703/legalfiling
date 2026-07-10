import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/helper/dialog/confirm_dialog.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_image.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class CompaniesScreen extends StatefulWidget {
  const CompaniesScreen({super.key});

  @override
  State<CompaniesScreen> createState() => _CompaniesScreenState();
}

class _CompaniesScreenState extends State<CompaniesScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CompanyViewModel>().getCompanyListApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "Companies",
            subtitle: "",
            height: 84.h,
          ),
          Expanded(
            child: Consumer<CompanyViewModel>(
              builder: (context, companyVM, _) {
                final getCompanyList = companyVM.getCompanyList?.data ?? [];

                if (companyVM.isLoading) {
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
                if(getCompanyList.isEmpty){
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
                  itemCount: getCompanyList.length,
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final company = getCompanyList[index];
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
                                clipBehavior: Clip.antiAlias,
                                child: company.logoUrl != null &&
                                    company.logoUrl!.trim().isNotEmpty
                                    ? CustomImage(
                                  imagePath:
                                  "${ApiEndpoints.fileBaseUrl}/${company.logoUrl}",
                                  fit: BoxFit.cover,
                                  isNetwork: true,
                                )
                                    : Icon(
                                  Icons.business,
                                  color: Colors.white,
                                  size: 20.sp,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: company.name??"",
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 2.h),
                                    CustomText(
                                      text: company.gstNumber??"",
                                      fontSize: 9.sp,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: () async {
                                  await context.push('${RouteNames.newCompany}/${company.id}');
                                  if (mounted) {
                                    await context.read<CompanyViewModel>().getCompanyListApi(context);
                                  }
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
                                    title: "Delete Company",
                                    message: "Are you sure you want to delete this company? This action cannot be undone.",
                                    confirmText: "Delete",
                                    cancelText: "Cancel",
                                    icon: Iconsax.trash,
                                    iconColor: Colors.red,
                                    confirmColor: Colors.red,
                                    // Optional: use an image instead of icon
                                    // imagePath: "assets/delete_illustration.png",
                                  );
                                  if (confirmed == true) {
                                    companyVM.deleteCompanyApi(context, companyId: company.id??"");
                                    // deleteCompanyApi(context, companyId: yourCompanyId);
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
                          Divider(height: 1,  color: Colors.grey.shade200,),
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
                                  text: company.email??"",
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
                                text: company.phone??"",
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
                                  text: "${company.city??""}, ${company.state??""}, ${company.country??""}",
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
            text: "Create Company",
              onPressed: () async {
                final result =
                await context.push('${RouteNames.newCompany}/0');

                if (result == true && mounted) {
                  context.read<CompanyViewModel>().getCompanyListApi(context);
                }
              }
          ),
        ),
      ),
    );
  }
}
