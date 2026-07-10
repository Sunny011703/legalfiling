import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/features/product/view_model/product_view_model.dart';
import 'package:provider/provider.dart';

class ProductWidget {


  static Future<void> showCategoryDialog({
    required BuildContext context,
    String? initialValue,
    required Function(String value) onSubmit}) async {
    final categoryVM = context.read<ProductViewModel>();
    final companyVM = context.read<CompanyViewModel>();

    final bool isEdit = initialValue != null;

    if (isEdit) {
      categoryVM.categoryController.text = initialValue;
    } else {
      categoryVM.categoryController.clear();
      categoryVM.categoryDescriptionController.clear();
    }

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(.12),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Icon(
                          isEdit ? Iconsax.edit : Iconsax.category,
                          color: AppColors.primaryColor,
                          size: 32.sp,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: isEdit
                                  ? "Edit Category"
                                  : "Add Category",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),

                            SizedBox(height: 6.h),

                            CustomText(
                              text: isEdit
                                  ? "Update your category name"
                                  : "Create a new category",
                              color: Colors.grey.shade600,
                              fontSize: 12.sp,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),
                  CustomTextField(
                    controller: categoryVM.categoryController,
                    labelText: "CATEGORY",
                    autofocus: true,
                    hintText: "Enter Category Name",
                  ),

                  SizedBox(height: 15.h),

                  CustomTextField(
                    controller:
                    categoryVM.categoryDescriptionController,
                    labelText: "DESCRIPTION",
                    maxLines: 3,
                    hintText: "Enter Description",
                  ),

                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          isOutlined: true,
                          textColor: AppColors.textDark,
                          text: "Cancel",
                          onPressed: () {
                            dialogContext.pop();
                          },
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child:CustomButton(
                          isLoading: categoryVM.isLoading,
                          text: isEdit ? "Update" : "Add",
                          onPressed: () async {
                            if (categoryVM.categoryController.text.trim().isEmpty) {
                              ToastService.show(context, "Please enter category name",type: ToastType.normal);
                              return;
                            }
                            await categoryVM.createCategoryApi(context, companyId: companyVM.selectedCompanyId??"");
                            onSubmit(
                              categoryVM.categoryController.text.trim(),
                            );

                          },
                        )
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Future<void> showBrandDialog({
    required BuildContext context,
    String? initialValue,
    required Function(String value) onSubmit,
  }) async {
    final productVM = context.read<ProductViewModel>();
    final companyVM = context.read<CompanyViewModel>();

    final bool isEdit = initialValue != null;

    if (isEdit) {
      productVM.brandController.text = initialValue;
    } else {
      productVM.brandController.clear();
      productVM.brandDescriptionController.clear();
    }

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(.12),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Icon(
                          isEdit ? Iconsax.edit : Iconsax.tag,
                          color: AppColors.primaryColor,
                          size: 32.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: isEdit ? "Edit Brand" : "Add Brand",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                            SizedBox(height: 6.h),
                            CustomText(
                              text: isEdit ? "Update your brand name" : "Create a new brand",
                              color: Colors.grey.shade600,
                              fontSize: 12.sp,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CustomTextField(
                    controller: productVM.brandController,
                    labelText: "BRAND",
                    autofocus: true,
                    hintText: "Enter Brand Name",
                  ),
                  SizedBox(height: 15.h),
                  CustomTextField(
                    controller: productVM.brandDescriptionController,
                    labelText: "DESCRIPTION",
                    maxLines: 3,
                    hintText: "Enter Description",
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          isOutlined: true,
                          textColor: AppColors.textDark,
                          text: "Cancel",
                          onPressed: () {
                            dialogContext.pop();
                          },
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomButton(
                          isLoading: productVM.isLoading,
                          text: isEdit ? "Update" : "Add",
                          onPressed: () async {
                            // 🔥 FIX: Validate brand name
                            if (productVM.brandController.text.trim().isEmpty) {
                              ToastService.show(context, "Please enter brand name", type: ToastType.normal);
                              return;
                            }

                            // 🔥 FIX: Validate company selected
                            if (companyVM.selectedCompanyId == null || companyVM.selectedCompanyId!.isEmpty) {
                              ToastService.show(context, "Please select a company first", type: ToastType.normal);
                              return;
                            }

                            // 🔥 FIX: Pass companyId properly
                            await productVM.createBrandApi(
                              context,
                              companyId: companyVM.selectedCompanyId!,
                            );

                            // 🔥 FIX: Call onSubmit with new brand name
                            onSubmit(productVM.brandController.text.trim());
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }



}