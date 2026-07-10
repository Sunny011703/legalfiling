import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_dropdown.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/catalog/view_model/catalog_view_model.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/features/product/view_model/product_view_model.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

class AddNewCatalogsScreen extends StatefulWidget {
  const AddNewCatalogsScreen({super.key});

  @override
  State<AddNewCatalogsScreen> createState() => _AddNewCatalogsScreenState();
}

class _AddNewCatalogsScreenState extends State<AddNewCatalogsScreen> {
  String? selectedCompany;
  final TextEditingController _qtyController = TextEditingController(text: "1");

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CompanyViewModel>().getCompanyListApi(context);
      context.read<ProductViewModel>().getProductApi(context);
    });
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final companyProvider = context.watch<CompanyViewModel>();
    final productVM = context.read<ProductViewModel>();
    final catalog = context.watch<CatalogViewModel>();
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            height: 130.h,
            isBack: true,
            title: "Add New Catalog",
            subtitle: "Create and manage invoices professionally",
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -55),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.r),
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
                          CustomText(
                            text: "Step 2/5",
                            color: AppColors.primary,
                          )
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
                              CustomDropdown<String>(
                                labelText: "COMPANY",
                                hintText: "--- Select Company ---",
                                value: companyProvider.selectedCompany,
                                items: companyProvider.getCompanyList?.data
                                        ?.map((e) => DropdownMenuItem<String>(
                                              value: e.name,
                                              child: Text(e.name ?? ''),
                                            ))
                                        .toList() ??
                                    [],
                                showActions: false,
                                isRequired: true,
                                onChanged: (value) {
                                  final company = companyProvider
                                      .getCompanyList?.data
                                      ?.firstWhere((e) => e.name == value);
                                  setState(() {
                                    companyProvider.selectedCompany = value;
                                    companyProvider.selectedCompanyId =
                                        company?.id;
                                    // Reset product selection when company changes
                                    productVM.selectedProductId = null;
                                    productVM.selectedProductName = null;
                                    catalog.tempProductId = null;
                                    catalog.tempProductItemId = null;
                                    catalog.catalogItems.clear(); // Clear existing catalog items as they might belong to previous company
                                  });
                                  debugPrint(
                                      "Company Id => ${companyProvider.selectedCompanyId}");
                                },
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: catalog.catalogNameController,
                                labelText: "Catalog Name",
                                hintText: "E.g Simmer Collection",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: catalog.descriptionController,
                                labelText: "Description",
                                hintText:
                                    "Write a brief description about the product",
                                isRequired: false,
                                maxLines: 4,
                              ),
                              SizedBox(height: 10.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8.h, vertical: 6.w),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: "Catalog Items",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey.shade800,
                                    ),
                                    SizedBox(height: 10.h),
                                    if (catalog.catalogItems.isNotEmpty)
                                      Column(
                                        children: catalog.catalogItems
                                            .asMap()
                                            .entries
                                            .map((entry) {
                                          int index = entry.key;
                                          Map<String, dynamic> item =
                                              entry.value;
                                          String productName = productVM
                                                  .getProduct?.data
                                                  ?.firstWhere((p) =>
                                                      p.id == item["productId"])
                                                  .name ??
                                              "Unknown";
                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 4.h),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: CustomText(
                                                    text:
                                                        "$productName (Qty: ${item["quantity"]})",
                                                    fontSize: 14.sp,
                                                  ),
                                                ),
                                                IconButton(
                                                  onPressed: () {
                                                    catalog.removeItem(index);
                                                    setState(() {});
                                                  },
                                                  icon: Icon(Iconsax.trash,
                                                      color: Colors.red,
                                                      size: 20.sp),
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      )
                                    else
                                      CustomText(
                                        text: "No items added yet",
                                        fontSize: 12.sp,
                                        color: Colors.grey.shade500,
                                      ),
                                    SizedBox(height: 10.h),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Expanded(
                                          flex: 7,
                                          child: CustomDropdown<String>(
                                            labelText: "Product",
                                            hintText: "Select Product",
                                            value:
                                                productVM.selectedProductId,
                                            items: productVM.getProduct?.data
                                                    ?.where((p) => p.companyId == companyProvider.selectedCompanyId)
                                                    .map((p) => DropdownMenuItem<String>(
                                                          value: p.id,
                                                          child: Text(p.name ?? 'Unknown'),
                                                        ))
                                                    .toList() ?? [],
                                            showActions: false,
                                            isRequired: true,
                                            onChanged: (value) {
                                              if (value != null) {
                                                final selectedProduct =
                                                    productVM.getProduct!.data!
                                                        .firstWhere(
                                                  (product) =>
                                                      product.id == value,
                                                );

                                                productVM.selectedProductId =
                                                    selectedProduct.id;
                                                productVM.selectedProductName =
                                                    selectedProduct.name;

                                                catalog.tempProductId =
                                                    selectedProduct.id;
                                                catalog.tempProductName =
                                                    selectedProduct.name;

                                                if (selectedProduct.items !=
                                                        null &&
                                                    selectedProduct
                                                        .items!.isNotEmpty) {
                                                  final item = selectedProduct
                                                      .items!.first;

                                                  catalog.tempProductItemId =
                                                      item.id;

                                                  catalog.tempPrice =
                                                      (item.unitPrice ?? 0)
                                                          .toDouble();

                                                  catalog.tempTaxPercent =
                                                      (item.taxPercent ?? 0)
                                                          .toDouble();

                                                  debugPrint(
                                                      "Product Item Id => ${item.id}");

                                                  debugPrint(
                                                      "Price => ${item.unitPrice}");

                                                  debugPrint(
                                                      "Tax => ${item.taxPercent}");
                                                }

                                                debugPrint(
                                                    "Selected Product Id => ${selectedProduct.id}");

                                                debugPrint(
                                                    "Selected Product Name => ${selectedProduct.name}");

                                                productVM.notifyListeners();
                                                setState(() {});
                                              }
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                          flex: 2,
                                          child: CustomTextField(
                                            controller:
                                                _qtyController, // ✅ नया controller
                                            labelText: "Qty",
                                            hintText: "1",
                                            isRequired: true,
                                            keyboardType: TextInputType.number,
                                            onChanged: (value) {
                                              catalog.tempQuantity =
                                                  int.tryParse(value) ?? 1;
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomButton(
                                          width: 60.w,
                                          text: "+ Add",
                                          onPressed: () {
                                            catalog.tempQuantity = int.tryParse(
                                                    _qtyController.text) ??
                                                1;

                                            catalog.addItem();

                                            debugPrint(
                                              "Catalog Items => ${jsonEncode(catalog.catalogItems)}",
                                            );

                                            _qtyController.text = "1";

                                            setState(() {});
                                          },
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20.h),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20.h),
                              CustomButton(
                                  isLoading: catalog.isLoading,
                                  text: "Create Catalog",
                                  onPressed: () {
                                    catalog.createCatalogApi(context,
                                        companyId:
                                            companyProvider.selectedCompanyId);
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
