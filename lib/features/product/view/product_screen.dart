import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/dialog/confirm_dialog.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/features/product/view_model/product_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProductViewModel>().getProductApi(context);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "Products",
            subtitle: "",
            height: 84.h,
          ),

          Expanded(
            child: Consumer<ProductViewModel>(
              builder: (context,productVM,_){
                final getProduct=productVM.getProduct?.data??[];
                if (productVM.isLoading) {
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
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                physics: const BouncingScrollPhysics(),
                itemCount: getProduct.length,
                itemBuilder: (context, index) {
                  final getData=getProduct[index];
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
                              height: 42.h,
                              width: 42.h,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(.08),
                                borderRadius:
                                BorderRadius.circular(10.r),
                              ),
                              child: Icon(
                                Icons.inventory_2_outlined,
                                color: AppColors.primary,
                                size: 20.sp,
                              ),
                            ),

                            SizedBox(width: 8.w),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: getData.name??"",
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),

                                  SizedBox(height: 2.h),

                                  CustomText(
                                    text:getData.skuCode??"",
                                    fontSize: 9.sp,
                                    color: Colors.grey,
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                            ),

                            _actionButton(
                              icon: Iconsax.edit,
                              color: Colors.blue,
                              onTap: () {},
                            ),

                            SizedBox(width: 5.w),

                            InkWell(
                              onTap: () async {
                                bool? confirmed = await ConfirmDialog.show(
                                  context: context,
                                  title: "Delete Products",
                                  message: "Are you sure you want to delete this Products? This action cannot be undone.",
                                  confirmText: "Delete",
                                  cancelText: "Cancel",
                                  icon: Iconsax.trash,
                                  iconColor: Colors.red,
                                  confirmColor: Colors.red,
                                  // Optional: use an image instead of icon
                                  // imagePath: "assets/delete_illustration.png",
                                );
                                if (confirmed == true) {
                                  productVM.deleteProductApi(context, productId: getData.id??"");
                                  // billingVM.deleteBillingToApi(context, billingId: getData.id??"");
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
                            Expanded(
                              child: _infoTile(
                                "Category",
                                getData.categoryName ?? getData.category?.name ?? "",
                              ),
                            ),
                            Expanded(
                              child: _infoTile(
                                "Brand",
                                getData.brandName ?? getData.brand?.name ?? "",
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 8.h),

                        Row(
                          children: [
                            Expanded(
                              child: _infoTile(
                                "Price",
                                "₹${(getData.items != null && getData.items!.isNotEmpty) ? getData.items!.first.unitPrice ?? "" : getData.unitPrice ?? ""}",
                              ),
                            ),
                            Expanded(
                              child: _infoTile(
                                "Stock",
                                "${productVM.formatQuantity((getData.items != null && getData.items!.isNotEmpty) ? getData.items!.first.stockQuantity : getData.stockQuantity)} ${getData.unit ?? ""}",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );}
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
            text: "Add Product",
            onPressed: () {
              context.push(RouteNames.newProducts);
            },
          ),
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap}) {return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        height: 30.h,
        width: 30.h,
        decoration: BoxDecoration(
          color: color.withOpacity(.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: color,
          size: 15.sp,
        ),
      ),
    );
  }
}

Widget _infoTile(String title, String value) {return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: 9.sp,
          color: Colors.grey.shade600,
        ),
      ),

      SizedBox(height: 2.h),

      Text(
        value,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}