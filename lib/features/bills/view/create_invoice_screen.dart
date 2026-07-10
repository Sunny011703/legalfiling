import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_dropdown.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/bills/view_model/bills_view_model.dart';
import 'package:legalfiling/features/catalog/view_model/catalog_view_model.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';

import '../../billing/view_model/billing_to_view_model.dart';
import '../../catalog/data/model/get_catalog_item_model.dart';

class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () {
        context.read<CompanyViewModel>().getCompanyListApi(context);
        context.read<BillingToViewModel>().getBillingToApi(context);
        context.read<CatalogViewModel>().getCatalogApi(context);
        context.read<CatalogViewModel>().getCatalogApi(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final companyProvider = context.watch<CompanyViewModel>();
    final billingToProvider = context.watch<BillingToViewModel>();
    final catalogProvider = context.watch<CatalogViewModel>();
    final billsProvider = context.watch<BillsViewModel>();
    final catalogs = catalogProvider.getCatalogItem?.data ?? [];

// Selected Catalog
    Data? selectedCatalog;

    if (catalogProvider.selectedCatalogId != null) {
      try {
        selectedCatalog = catalogs.firstWhere(
          (e) => e.id == catalogProvider.selectedCatalogId,
        );
      } catch (e) {
        selectedCatalog = null;
      }
    }

    final List<Items> catalogItems = selectedCatalog?.items ?? [];

    double subtotal = 0;
    double taxAmount = 0;

    for (final item in catalogItems) {
      final price = (item.product?.items?.first.unitPrice ?? 0).toDouble();
      final qty = (item.quantity ?? 1).toDouble();
      final taxPercent =
          (item.product?.items?.first.taxPercent ?? 0).toDouble();

      subtotal += price * qty;
      taxAmount += (price * qty * taxPercent) / 100;
    }

    double discountValue =
        double.tryParse(billsProvider.discountController.text) ?? 0.0;
    double discountAmount = 0;
    if (billsProvider.isAmountSelected) {
      discountAmount = discountValue;
    } else {
      discountAmount = (subtotal * discountValue) / 100;
    }

    final total = subtotal + taxAmount - discountAmount;

    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            isBack: true,
            title: "Create Invoice",
            subtitle: "",
            height: 130.h,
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
                              icon: Iconsax.building_3,
                              title: "Company",
                            ),
                            WidgetHelper.divider(),
                            WidgetHelper.stepItem(
                              icon: Iconsax.profile_2user,
                              title: "Customer",
                            ),
                            WidgetHelper.divider(),
                            WidgetHelper.stepItem(
                              icon: Iconsax.menu,
                              title: "Catalog",
                            ),
                            WidgetHelper.divider(),
                            WidgetHelper.stepItem(
                              icon: Iconsax.eye,
                              title: "Invoice",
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
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomDropdown<String>(
                                      labelText: "COMPANY",
                                      hintText: "--Select Company--",
                                      value: companyProvider.selectedCompany,
                                      items: companyProvider
                                              .getCompanyList?.data
                                              ?.map((e) =>
                                                  DropdownMenuItem<String>(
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
                                            ?.firstWhere(
                                                (e) => e.name == value);
                                        setState(() {
                                          companyProvider.selectedCompany =
                                              value;
                                          companyProvider.selectedCompanyId =
                                              company?.id;
                                          // productVM.resetCategoryData();
                                          // _isCategoryLoading = false; // Category reload trigger karne ke liye
                                        });
                                        debugPrint(
                                            "Company Id => ${companyProvider.selectedCompanyId}");
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: CustomDropdown<String>(
                                      labelText: "Customer",
                                      hintText: "--Select customer--",
                                      value: billingToProvider.selectedCustomer,
                                      items: billingToProvider.getBilling?.data
                                              ?.map((e) =>
                                                  DropdownMenuItem<String>(
                                                    value: e.name,
                                                    child: Text(e.name ?? ''),
                                                  ))
                                              .toList() ??
                                          [],
                                      showActions: false,
                                      isRequired: true,
                                      onChanged: (value) {
                                        final customer = billingToProvider
                                            .getBilling?.data
                                            ?.firstWhere(
                                                (e) => e.name == value);
                                        setState(() {
                                          billingToProvider.selectedCustomer =
                                              value;
                                          billingToProvider.selectedCustomerId =
                                              customer?.id;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              if (companyProvider.selectedCompany != null)
                                SizedBox(height: 10.h),
                              if (companyProvider.selectedCompany != null)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 8.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(.08),
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: AppColors.primary.withOpacity(.2),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8.w),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary
                                              .withOpacity(.15),
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        child: Icon(
                                          Iconsax.document,
                                          color: AppColors.primary,
                                          size: 20.sp,
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              text: "Assigned Template",
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                            SizedBox(height: 2.h),
                                            CustomText(
                                              text: "Template Attached",
                                              fontSize: 11.sp,
                                              color: Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      InkWell(
                                        onTap: () {
                                          // View Template
                                        },
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 14.w,
                                            vertical: 8.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            borderRadius:
                                                BorderRadius.circular(8.r),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Iconsax.eye,
                                                color: Colors.white,
                                                size: 16.sp,
                                              ),
                                              SizedBox(width: 5.w),
                                              CustomText(
                                                text: "View",
                                                color: Colors.white,
                                                fontSize: 12.sp,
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
                              CustomDropdown<String>(
                                  labelText: "CATALOG",
                                  hintText: "---Select Company---",
                                  value: catalogProvider.selectedCatalog,
                                  showActions: false,
                                  isRequired: true,
                                  items: (catalogProvider
                                              .getCatalogItem?.data ??
                                          [])
                                      .map(
                                        (e) => DropdownMenuItem<String>(
                                          value: e.name,
                                          child: CustomText(text: e.name ?? ""),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    final catalog = catalogProvider
                                        .getCatalogItem?.data
                                        ?.where((e) => e.name == value)
                                        .toList();
                                    setState(() {
                                      catalogProvider.selectedCatalog = value;
                                      catalogProvider.selectedCatalogId =
                                          catalog?.isNotEmpty == true
                                              ? catalog!.first.id
                                              : null;
                                    });
                                  }),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller:
                                    billsProvider.invoiceNumberController,
                                labelText: "Invoice Number",
                                hintText: "E.g INV-2026-738",
                                isRequired: true,
                                readOnly: true,
                              ),
                              SizedBox(height: 10.h),
                              Align(
                                  alignment: Alignment.topLeft,
                                  child: CustomText(
                                    text: "DISCOUNT",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  )),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Container(
                                    height: 48,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              billsProvider.isAmountSelected =
                                                  true;
                                            });
                                          },
                                          child: Container(
                                            width: 40,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color:
                                                  billsProvider.isAmountSelected
                                                      ? AppColors.primary
                                                      : Colors.grey.shade200,
                                              borderRadius:
                                                  const BorderRadius.only(
                                                topLeft: Radius.circular(8),
                                                bottomLeft: Radius.circular(8),
                                              ),
                                            ),
                                            child: Text(
                                              "₹",
                                              style: TextStyle(
                                                color: billsProvider
                                                        .isAmountSelected
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              billsProvider.isAmountSelected =
                                                  false;
                                            });
                                          },
                                          child: Container(
                                            width: 40,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: !billsProvider
                                                      .isAmountSelected
                                                  ? AppColors.primary
                                                  : Colors.grey.shade100,
                                              border: Border(
                                                left: BorderSide(
                                                    color:
                                                        Colors.grey.shade300),
                                                right: BorderSide(
                                                    color:
                                                        Colors.grey.shade300),
                                              ),
                                            ),
                                            child: Text(
                                              "%",
                                              style: TextStyle(
                                                color: !billsProvider
                                                        .isAmountSelected
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 150,
                                          child: TextFormField(
                                            controller: billsProvider
                                                .discountController,
                                            keyboardType: TextInputType.number,
                                            onChanged: (val) {
                                              setState(() {});
                                            },
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 12),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (catalogProvider.selectedCatalog != null)
                                SizedBox(height: 10.h),
                              if (catalogProvider.selectedCatalog != null)
                                Container(
                                  padding: EdgeInsets.all(14.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(
                                      color: AppColors.primary.withOpacity(0.2),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8.w),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withOpacity(0.12),
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            child: Icon(
                                              Iconsax.backward_item,
                                              size: 18.sp,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                          SizedBox(width: 10.w),
                                          Expanded(
                                            child: CustomText(
                                              text:
                                                  "${selectedCatalog?.name ?? ""} \n(${selectedCatalog?.items?.length ?? 0} items)",
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.w,
                                              vertical: 6.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withOpacity(0.15),
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                            ),
                                            child: CustomText(
                                              text: "Auto-create on save",
                                              fontSize: 11.sp,
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Divider(
                                        thickness: 0.5,
                                        color: Colors.grey.shade400,
                                      ),
                                      SizedBox(height: 5.h),
                                      Container(
                                        padding: EdgeInsets.all(8.w),
                                        decoration: BoxDecoration(
                                          color: AppColors.white0,
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          border: Border.all(
                                            color: Colors.grey.shade200,
                                          ),
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CustomText(
                                                        text: catalogItems
                                                                .isNotEmpty
                                                            ? catalogItems
                                                                    .first
                                                                    .product
                                                                    ?.name ??
                                                                ""
                                                            : "No Product",
                                                        color:
                                                            AppColors.primary,
                                                        fontSize: 13.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                      CustomText(
                                                        text:
                                                            "${catalogItems.isNotEmpty ? "(Batch:${catalogItems.first.product?.items?.first.batchNo ?? ""})" : ""} ${catalogItems.isNotEmpty ? catalogItems.first.product?.skuCode ?? "" : ""}",
                                                        fontSize: 10.sp,
                                                        color: Colors
                                                            .grey.shade700,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 6.h),
                                                  CustomText(
                                                    text: catalogItems
                                                            .isNotEmpty
                                                        ? "${catalogItems.first.quantity ?? 0} × ${catalogItems.first.product?.items?.first.unitPrice ?? 0} (Tax: ${catalogItems.first.product?.items?.first.taxPercent ?? 0}%)"
                                                        : "",
                                                    color: Colors.grey.shade600,
                                                    fontSize: 12.sp,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            CustomText(
                                              text: catalogItems.isNotEmpty
                                                  ? "Rs. ${catalogItems.first.product?.items?.first.unitPrice ?? 0}"
                                                  : "Rs.0",
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textDark,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 5.h),
                                      Divider(
                                        thickness: 0.5,
                                        color: Colors.grey.shade400,
                                      ),
                                      SizedBox(height: 5.h),
                                      IntrinsicHeight(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: "Subtotal",
                                                    fontSize: 12.sp,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  SizedBox(height: 4.h),
                                                  CustomText(
                                                    text:
                                                        "Rs ${subtotal.toStringAsFixed(2)}",
                                                    color: AppColors.textDark,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13.sp,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            VerticalDivider(
                                              width: 20.w,
                                              thickness: 1,
                                              color: Colors.grey.shade400,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: "Tax",
                                                    fontSize: 12.sp,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  SizedBox(height: 4.h),
                                                  CustomText(
                                                    text:
                                                        "Rs ${taxAmount.toStringAsFixed(2)}",
                                                    color: AppColors.textDark,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13.sp,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            VerticalDivider(
                                              width: 20.w,
                                              thickness: 1,
                                              color: Colors.grey.shade400,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  CustomText(
                                                    text: "Total",
                                                    fontSize: 12.sp,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  SizedBox(height: 4.h),
                                                  CustomText(
                                                    text:
                                                        "Rs ${total.toStringAsFixed(2)}",
                                                    color: AppColors.primary,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14.sp,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              SizedBox(height: 20.h),
                              CustomButton(
                                  isLoading: billsProvider.isLoading,
                                  text: "Continue",
                                  onPressed: () {
                                    if (companyProvider.selectedCompanyId ==
                                        null) {
                                      ToastService.show(
                                          context, "Please select a company",
                                          type: ToastType.error);
                                      return;
                                    }
                                    if (billingToProvider.selectedCustomerId ==
                                        null) {
                                      ToastService.show(
                                          context, "Please select a customer",
                                          type: ToastType.error);
                                      return;
                                    }
                                    if (catalogProvider.selectedCatalogId ==
                                        null) {
                                      ToastService.show(
                                          context, "Please select a catalog",
                                          type: ToastType.error);
                                      return;
                                    }

                                    final List<Map<String, dynamic>> formattedItems = [];
                                    for (final item in catalogItems) {
                                      final price = (item.product?.items?.first.unitPrice ?? 0).toDouble();
                                      final qty = (item.quantity ?? 1).toDouble();
                                      final taxPercent = (item.product?.items?.first.taxPercent ?? 0).toDouble();
                                      final itemTotal = price * qty;
                                      
                                      formattedItems.add({
                                        "productItemId": item.productItemId ?? "",
                                        "catalogItemId": item.id ?? "",
                                        "itemName": item.product?.name ?? "",
                                        "description": item.product?.description ?? "",
                                        "quantity": qty,
                                        "price": price,
                                        "taxPercent": taxPercent,
                                        "discountAmount": 0,
                                        "total": itemTotal,
                                      });
                                    }

                                    final data = {
                                      "companyId":
                                          companyProvider.selectedCompanyId,
                                      "customerId":
                                          billingToProvider.selectedCustomerId,
                                      "catalogId":
                                          catalogProvider.selectedCatalogId,
                                      "invoiceNumber": billsProvider
                                          .invoiceNumberController.text,
                                      "subTotal": subtotal,
                                      "taxAmount": taxAmount,
                                      "discountAmount": discountAmount,
                                      "totalAmount": total,
                                      "description": "Invoice created from UI",
                                      "isGuestUser": false,
                                      "items": formattedItems,
                                    };

                                    billsProvider.createInvoiceApi(
                                        context, data);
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
