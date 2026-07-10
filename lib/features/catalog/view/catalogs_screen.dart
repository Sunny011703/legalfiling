import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/dialog/confirm_dialog.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/catalog/view_model/catalog_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class CatalogsScreen extends StatefulWidget {
  const CatalogsScreen({super.key});

  @override
  State<CatalogsScreen> createState() => _CatalogsScreenState();
}

class _CatalogsScreenState extends State<CatalogsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () {
        context.read<CatalogViewModel>().getCatalogApi(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "Catalogs",
            subtitle: "",
            height: 84.h,
          ),
          Expanded(
            child: Consumer<CatalogViewModel>(builder: (context, catalogVM, _) {
              final getDatalog = catalogVM.getCatalogItem?.data ?? [];
              if (catalogVM.isLoading) {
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
              if (getDatalog.isEmpty) {
                return Center(
                  child: CustomText(
                    text: "No companies found. Please create a company.",
                    fontSize: 13.sp,
                    color: Colors.grey,
                  ),
                );
              }
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
                child: ListView.builder(
                  itemCount: getDatalog.length,
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final getData = getDatalog[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 8.h),
                      padding: EdgeInsets.all(4.r),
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
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 35.h,
                                  width: 35.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Icon(
                                    Icons.menu_book,
                                    color: Colors.white,
                                    size: 22.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: getData.name ?? "",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4.h),
                                      CustomText(
                                        text:
                                            "Items: ${(getData.items?.isNotEmpty == true) ? getData.items!.first.product?.items?.length ?? 0 : 0}",
                                        fontSize: 11.sp,
                                        color: Colors.grey,
                                      )
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () {},
                                  child: Container(
                                    height: 30.h,
                                    width: 30.h,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      Iconsax.edit,
                                      size: 16.sp,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                InkWell(
                                  onTap: () async {
                                    bool? confirmed = await ConfirmDialog.show(
                                      context: context,
                                      title: "Delete Catalog",
                                      message:
                                          "Are you sure you want to delete this catalog? This action cannot be undone.",
                                      confirmText: "Delete",
                                      cancelText: "Cancel",
                                      icon: Iconsax.trash,
                                      iconColor: Colors.red,
                                      confirmColor: Colors.red,
                                    );
                                    if (confirmed == true) {
                                      await catalogVM.deleteCatalogApi(
                                        context,
                                        catalogId: getData.id ?? "",
                                      );
                                      await catalogVM.getCatalogApi(context);
                                      setState(() {});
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
                                )
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Divider(height: 1, color: Colors.grey.shade200),
                            SizedBox(height: 12.h),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  (getData.items?.isNotEmpty == true &&
                                          getData.items!.first.product?.name
                                                  ?.isNotEmpty ==
                                              true)
                                      ? Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 6.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius:
                                                BorderRadius.circular(8.r),
                                          ),
                                          child: CustomText(
                                            text: getData.items!.first.product!
                                                    .name ??
                                                "",
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                  if (getData.items != null &&
                                      getData.items!.isNotEmpty)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                        vertical: 6.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                      child: CustomText(
                                        text:
                                            "Batch: ${getData.items!.first.product?.items != null && getData.items!.first.product!.items!.isNotEmpty ? getData.items!.first.product!.items!.first.batchNo ?? "0" : "0"} "
                                            "${getData.items!.first.product?.brand?.name ?? "0"}",
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  if (getData.items != null &&
                                      getData.items!.isNotEmpty)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            AppColors.primary.withOpacity(.08),
                                        border: Border.all(
                                          color:
                                              AppColors.primary.withOpacity(.3),
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                      child: CustomText(
                                        text:
                                            "Qty: ${getData.items!.first.quantity ?? 0}",
                                        fontSize: 11.sp,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if ((getData.description ?? "")
                                .trim()
                                .isNotEmpty) ...[
                              SizedBox(height: 8.h),
                              CustomText(
                                text: getData.description ?? "",
                                fontSize: 11.sp,
                                color: AppColors.lightGrey,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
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
            text: "New Catalog",
            onPressed: () {
              context.push(RouteNames.newCatalog);
            },
          ),
        ),
      ),
    );
  }
}
