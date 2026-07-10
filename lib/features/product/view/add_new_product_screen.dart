import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_dropdown.dart'
    show CustomDropdown;
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/features/product/view_model/product_view_model.dart';
import 'package:legalfiling/features/product/widget/product_widget.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';
import 'package:legalfiling/features/product/data/model/get_category_model.dart'
    as category;

import '../data/model/get_brand_model.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  List<int> variations = [0];

  void addVariation() {
    setState(() {
      variations.add(variations.length);
    });
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CompanyViewModel>().getCompanyListApi(context);
      context.read<ProductViewModel>().getBrandApi(context);
    });
  }

  final List<DropdownMenuItem<String>> unitItems = const [
    DropdownMenuItem(value: "PCS", child: Text("PCS")),
    DropdownMenuItem(value: "KGS", child: Text("KGS")),
    DropdownMenuItem(value: "LTR", child: Text("LTR")),
    DropdownMenuItem(value: "MTR", child: Text("MTR")),
    DropdownMenuItem(value: "BOX", child: Text("BOX")),
    DropdownMenuItem(value: "SET", child: Text("SET")),
    DropdownMenuItem(value: "NOS", child: Text("NOS")),
    DropdownMenuItem(value: "PKT", child: Text("PKT")),
    DropdownMenuItem(value: "DZN", child: Text("DZN")),
    DropdownMenuItem(value: "PAIR", child: Text("PAIR")),
  ];

  bool _isCategoryLoading = false;

  @override
  Widget build(BuildContext context) {
    final companyProvider = context.watch<CompanyViewModel>();
    final productVM = context.watch<ProductViewModel>();

    if (companyProvider.selectedCompanyId != null &&
        companyProvider.selectedCompanyId!.isNotEmpty &&
        !_isCategoryLoading &&
        !productVM.isLoading) {
      _isCategoryLoading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        productVM.getCategoryApi(context,
            companyId: companyProvider.selectedCompanyId);
      });
    }

    if (companyProvider.selectedCompanyId != null &&
        companyProvider.selectedCompanyId!.isNotEmpty) {
      final categoryNames =
          productVM.getCategory?.data?.map((e) => e.name).toList() ?? [];
      if (productVM.selectedCategory != null &&
          !categoryNames.contains(productVM.selectedCategory)) {
        productVM.selectedCategory = null;
      }
    }

    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            height: 130.h,
            isBack: true,
            title: "Create Product",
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
                          CustomText(text: "Step 2/5", color: AppColors.primary)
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
                                    productVM.resetCategoryData();
                                    productVM.selectedBrand = null;
                                    productVM.selectedBrandId = null;
                                    _isCategoryLoading =
                                        false; // Category reload trigger karne ke liye
                                  });
                                  debugPrint(
                                      "Company Id => ${companyProvider.selectedCompanyId}");
                                },
                              ),
                              SizedBox(height: 10.h),
                              GestureDetector(
                                onTap: () {
                                  if (companyProvider.selectedCompany == null ||
                                      companyProvider
                                          .selectedCompany!.isEmpty) {
                                    ToastService.show(context,
                                        "Please select a company first",
                                        type: ToastType.normal);
                                  }
                                },
                                child: AbsorbPointer(
                                  absorbing:
                                      companyProvider.selectedCompany == null ||
                                          productVM.isLoading,
                                  child: Consumer<ProductViewModel>(
                                    builder: (context, productVM, child) {
                                      final categories = productVM
                                              .getCategory?.data
                                              ?.map((e) => e.name ?? '')
                                              .toList() ??
                                          [];
                                      return CustomDropdown<String>(
                                        labelText: "CATEGORY",
                                        hintText: categories.isEmpty
                                            ? "No categories found"
                                            : "--- Select Category ---",
                                        isRequired: true,
                                        addButtonText: "Add Category",
                                        value: productVM.selectedCategory,
                                        items: productVM.getCategory?.data
                                                ?.map((e) {
                                              return DropdownMenuItem<String>(
                                                value: e.name,
                                                child: Text(e.name ?? ''),
                                              );
                                            }).toList() ??
                                            [],
                                        showActions: true,
                                        onAddCategory: () {
                                          ProductWidget.showCategoryDialog(
                                            context: context,
                                            onSubmit: (value) {
                                              setState(() {
                                                final newCategory =
                                                    category.Data(
                                                  name: value,
                                                );
                                                productVM.getCategory?.data
                                                    ?.add(newCategory);
                                                productVM.selectedCategory =
                                                    value;
                                              });
                                            },
                                          );
                                        },
                                        onEdit: (value) {
                                          if (value == null) return;
                                          final index = productVM
                                                  .getCategory?.data
                                                  ?.indexWhere(
                                                      (e) => e.name == value) ??
                                              -1;
                                          if (index == -1) return;
                                          ProductWidget.showCategoryDialog(
                                            context: context,
                                            initialValue: value,
                                            onSubmit: (updatedValue) {
                                              setState(() {
                                                if (productVM.getCategory
                                                            ?.data !=
                                                        null &&
                                                    index <
                                                        productVM.getCategory!
                                                            .data!.length) {
                                                  productVM.getCategory!
                                                          .data![index] =
                                                      category.Data(
                                                    id: productVM.getCategory!
                                                        .data![index].id,
                                                    companyId: productVM
                                                        .getCategory!
                                                        .data![index]
                                                        .companyId,
                                                    name: updatedValue,
                                                    description: productVM
                                                        .getCategory!
                                                        .data![index]
                                                        .description,
                                                    createdAt: productVM
                                                        .getCategory!
                                                        .data![index]
                                                        .createdAt,
                                                  );
                                                  if (productVM
                                                          .selectedCategory ==
                                                      value) {
                                                    productVM.selectedCategory =
                                                        updatedValue;
                                                  }
                                                }
                                              });
                                            },
                                          );
                                        },
                                        onDelete: (value) {
                                          if (value == null) return;
                                          setState(() {
                                            productVM.getCategory?.data
                                                ?.removeWhere(
                                                    (e) => e.name == value);
                                            if (productVM.selectedCategory ==
                                                value) {
                                              productVM.selectedCategory = null;
                                            }
                                          });
                                        },
                                        onChanged: (value) {
                                          setState(() {
                                            productVM.selectedCategory = value;
                                          });
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Consumer<ProductViewModel>(
                                builder: (context, productVM, child) {
                                  // 🔥 FIX: Unique brands use karo and filter by company
                                  final brands = productVM.uniqueBrands
                                      .where((b) => b.companyId == companyProvider.selectedCompanyId)
                                      .toList();

                                  return CustomDropdown<String>(
                                    labelText: "BRAND",
                                    hintText: brands.isEmpty
                                        ? "No brands found"
                                        : "--- Select Brand ---",
                                    isRequired: true,
                                    addButtonText: "Add Brand",
                                    value: productVM.selectedBrand,
                                    items: brands.map((e) {
                                      return DropdownMenuItem<String>(
                                        value: e.name,
                                        child: Text(e.name ?? ''),
                                      );
                                    }).toList(),
                                    showActions: true,
                                    onAddCategory: () {
                                      ProductWidget.showBrandDialog(
                                        context: context,
                                        onSubmit: (value) {
                                          setState(() {
                                            // 🔥 FIX: Check if brand already exists
                                            final exists = productVM
                                                    .getBrand?.data
                                                    ?.any((e) =>
                                                        e.name == value) ??
                                                false;
                                            if (exists) {
                                              ToastService.show(context,
                                                  "Brand already exists",
                                                  type: ToastType.normal);
                                              return;
                                            }

                                            final newBrand = BrandData(
                                              name: value,
                                              companyId: companyProvider
                                                  .selectedCompanyId,
                                            );
                                            if (productVM.getBrand?.data ==
                                                null) {
                                              productVM.getBrand =
                                                  GetBrandModel(data: []);
                                            }
                                            productVM.getBrand?.data
                                                ?.add(newBrand);
                                            productVM.selectedBrand = value;
                                            productVM.selectedBrandId =
                                                newBrand.id;
                                          });
                                        },
                                      );
                                    },
                                    onEdit: (value) {
                                      if (value == null) return;
                                      final index = productVM.getBrand?.data
                                              ?.indexWhere(
                                                  (e) => e.name == value && e.companyId == companyProvider.selectedCompanyId) ??
                                          -1;
                                      if (index == -1) return;
                                      ProductWidget.showBrandDialog(
                                        context: context,
                                        initialValue: value,
                                        onSubmit: (updatedValue) {
                                          setState(() {
                                            if (productVM.getBrand?.data !=
                                                    null &&
                                                index <
                                                    productVM.getBrand!.data!
                                                        .length) {
                                              // 🔥 FIX: Check for duplicate before update
                                              final duplicateExists = productVM
                                                      .getBrand?.data
                                                      ?.any((e) =>
                                                          e.name ==
                                                              updatedValue &&
                                                          e.name != value) ??
                                                  false;

                                              if (duplicateExists) {
                                                ToastService.show(context,
                                                    "Brand already exists",
                                                    type: ToastType.normal);
                                                return;
                                              }

                                              final existingItem = productVM
                                                  .getBrand!.data![index];
                                              productVM.getBrand!.data![index] =
                                                  BrandData(
                                                id: existingItem.id,
                                                companyId:
                                                    existingItem.companyId,
                                                name: updatedValue,
                                                description:
                                                    existingItem.description,
                                                createdAt:
                                                    existingItem.createdAt,
                                              );
                                              if (productVM.selectedBrand ==
                                                  value) {
                                                productVM.selectedBrand =
                                                    updatedValue;
                                              }
                                            }
                                          });
                                        },
                                      );
                                    },
                                    onDelete: (value) {
                                      if (value == null) return;
                                      setState(() {
                                        productVM.getBrand?.data?.removeWhere(
                                            (e) => e.name == value && e.companyId == companyProvider.selectedCompanyId);
                                        if (productVM.selectedBrand == value) {
                                          productVM.selectedBrand = null;
                                          productVM.selectedBrandId = null;
                                        }
                                      });
                                    },
                                    onChanged: (value) {
                                      setState(() {
                                        productVM.selectedBrand = value;
                                        final selectedBrand = productVM
                                            .getBrand?.data
                                            ?.firstWhere(
                                          (e) => e.name == value && e.companyId == companyProvider.selectedCompanyId,
                                          orElse: () => BrandData(),
                                        );
                                        productVM.selectedBrandId =
                                            selectedBrand?.id;
                                      });
                                    },
                                  );
                                },
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                labelText: "Product Name ",
                                controller: productVM.productNameController,
                                hintText: "E.g iPhone 14 Pro Max",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                labelText: "SKU Code",
                                controller: productVM.skuController,
                                hintText: "E.g SKU-01234567",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                labelText: "HSN / SAC Code",
                                controller: productVM.hsnController,
                                hintText: "E.g 8612/85",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomDropdown<String>(
                                labelText: "UNIT",
                                hintText: "--- Select Unit ---",
                                isRequired: true,
                                value: productVM.selectedUnit,
                                items: unitItems,
                                showActions: false,
                                onChanged: (value) {
                                  setState(() {
                                    productVM.selectedUnit = value;
                                    productVM.unitController.text = value ?? '';
                                  });
                                },
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                labelText: "Description",
                                controller: productVM.descriptionController,
                                hintText:
                                    "Write a brief description about the product",
                                isRequired: false,
                                maxLines: 4,
                              ),
                              SizedBox(height: 10.h),
                              Container(
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 12.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(12.r),
                                          topRight: Radius.circular(12.r),
                                        ),
                                      ),
                                      child: Text(
                                        "Product Variations / Lots",
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: SizedBox(
                                        width: 900.w,
                                        child: Column(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 12.w,
                                                vertical: 10.h,
                                              ),
                                              color: Colors.grey.shade50,
                                              child: Row(
                                                children: [
                                                  _header("ITEM NAME *", 180),
                                                  _header("BATCH NO", 110),
                                                  _header("PRICE (₹) *", 110),
                                                  _header("TAX %", 80),
                                                  _header("STOCK QTY *", 100),
                                                  _header("REMARKS", 140),
                                                  const SizedBox(width: 50),
                                                ],
                                              ),
                                            ),
                                            Divider(height: 1),
                                            ListView.builder(
                                              shrinkWrap: true,
                                              padding: EdgeInsets.zero,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: variations.length,
                                              itemBuilder: (context, index) {
                                                return Padding(
                                                  padding: EdgeInsets.all(12.r),
                                                  child: Row(
                                                    children: [
                                                      _field(
                                                        180,
                                                        controller: productVM
                                                            .itemNameController,
                                                        "E.g. Lot A",
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      _field(
                                                        110,
                                                        controller: productVM
                                                            .batchNoController,
                                                        "BATCH-01",
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      _field(
                                                        110,
                                                        "0",
                                                        controller: productVM
                                                            .unitPriceController,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      _field(
                                                        80,
                                                        "18",
                                                        controller: productVM
                                                            .textPercentController,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      _field(
                                                        100,
                                                        controller: productVM
                                                            .stockQuantityController,
                                                        "0",
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      SizedBox(
                                                        width: 180.w,
                                                        child: CustomTextField(
                                                          hintText:
                                                              "Any additional info",
                                                          isRequired: false,
                                                        ),
                                                      ),
                                                      SizedBox(width: 8.w),
                                                      Container(
                                                        height: 42.h,
                                                        width: 42.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.red
                                                              .withOpacity(.08),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                        ),
                                                        child: IconButton(
                                                          onPressed: () {
                                                            setState(() {
                                                              variations
                                                                  .removeAt(
                                                                      index);
                                                            });
                                                          },
                                                          icon: Icon(
                                                            Icons
                                                                .delete_outline,
                                                            color: Colors.red,
                                                            size: 18.sp,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Divider(height: 1),
                                    Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: CustomButton(
                                          width: 150.w,
                                          text: "+ Add Variation / Lot",
                                          onPressed: addVariation,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20.h),
                              CustomButton(
                                isLoading: productVM.isLoading,
                                text: "Create Product",
                                onPressed: () {
                                  productVM.createProductApi(context,
                                      companyId:
                                          companyProvider.selectedCompanyId!);
                                },
                              ),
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

Widget _header(String text, double width) {
  return SizedBox(
    width: width,
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w700,
        color: Colors.blueGrey,
      ),
    ),
  );
}

Widget _field(
  double width,
  String hint, {
  TextEditingController? controller,
  TextInputType keyboardType = TextInputType.text,
}) {
  return SizedBox(
    width: width,
    child: CustomTextField(
      hintText: hint,
      controller: controller,
      keyboardType: keyboardType,
      isRequired: false,
    ),
  );
}
