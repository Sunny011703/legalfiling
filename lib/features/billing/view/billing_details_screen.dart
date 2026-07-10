import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_dropdown.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/billing/view_model/billing_to_view_model.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_text.dart' show CustomText;

class BillingDetailsScreen extends StatefulWidget {
  const BillingDetailsScreen({super.key,required this.billingId});
  final String billingId;

  @override
  State<BillingDetailsScreen> createState() => _BillingDetailsScreenState();
}

class _BillingDetailsScreenState extends State<BillingDetailsScreen> {
  String selectedType = "INDIVIDUAL";

  @override
  void initState() {
    super.initState();
    // Load India as default country
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final companyVM = context.read<CompanyViewModel>();
      companyVM.onCountryChanged('India').then((value) {
        context.read<BillingToViewModel>().setData(widget.billingId);
      },);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<BillingToViewModel>();
    final companyVM = context.watch<CompanyViewModel>();

    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            height: 130.h,
            isBack: true,
            title: "Create Billing To",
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
                    Row(
                      children: [
                        WidgetHelper.customRadioButton(
                          title: "INDIVIDUAL",
                          value: "INDIVIDUAL",
                          groupValue: selectedType,
                          onChanged: (value) {
                            setState(() {
                              selectedType = value!;
                            });
                          },
                        ),
                        SizedBox(width: 20.w),
                        WidgetHelper.customRadioButton(
                          title: "COMPANY",
                          value: "COMPANY",
                          groupValue: selectedType,
                          onChanged: (value) {
                            setState(() {
                              selectedType = value!;
                            });
                          },
                        ),
                      ],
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
                                hintText: "--Select Company--",
                                value: companyVM.selectedCompany,
                                items: companyVM.getCompanyList?.data?.map((e) => DropdownMenuItem<String>(
                                  value: e.name,
                                  child: Text(e.name ?? ''),
                                )).toList() ?? [],
                                showActions: false,
                                isRequired: true,
                                onChanged: (value) {
                                  final company = companyVM.getCompanyList?.data?.firstWhere((e) => e.name == value);
                                  setState(() {
                                    companyVM.selectedCompany = value;
                                    companyVM.selectedCompanyId = company?.id;
                                  });
                                  debugPrint("Company Id => ${companyVM.selectedCompanyId}");
                                },
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: controller.nameController,
                                labelText: "CUSTOMER NAME",
                                hintText: "Enter customer Name",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: controller.emailController,
                                labelText: "EMAIL",
                                hintText: "Enter email Id",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: controller.phoneController,
                                labelText: "PHONE",
                                hintText: "Enter phone number",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              if (selectedType != "INDIVIDUAL")
                                CustomTextField(
                                  controller: controller.gstNumberController,
                                  labelText: "GST",
                                  hintText: "Enter GST number",
                                  isRequired: false,
                                ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: controller.addressController,
                                labelText: "ADDRESS",
                                hintText: "Enter company address",
                                isRequired: true,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: controller.postalController,
                                labelText: "POSTAL CODE",
                                hintText: "Enter postal code",
                                isRequired: false,
                              ),
                              SizedBox(height: 10.h),
                              // Country dropdown removed - default India
                              // Directly show State dropdown
                              CustomDropdown(
                                items: companyVM.states
                                    .map(
                                      (state) => DropdownMenuItem<String>(
                                    value: state,
                                    child: Text(state),
                                  ),
                                )
                                    .toList(),
                                labelText: "STATE",
                                hintText: "Select State",
                                isRequired: true,
                                value: companyVM.selectedState,
                                onChanged: (value) async {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  if (value != null) {
                                    await companyVM.onStateChanged(value);
                                  }
                                },
                              ),
                              SizedBox(height: 10.h),
                              CustomDropdown(
                                items: companyVM.cities
                                    .map(
                                      (city) => DropdownMenuItem<String>(
                                    value: city,
                                    child: Text(city),
                                  ),
                                )
                                    .toList(),
                                labelText: "CITY",
                                hintText: "Select City",
                                isRequired: true,
                                value: companyVM.selectedCity,
                                onChanged: (value) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  if (value != null) {
                                    companyVM.onCityChanged(value);
                                  }
                                },
                              ),
                              SizedBox(height: 20.h),
                              CustomButton(
                                isLoading:  controller.isLoading,
                                text: widget.billingId.isNotEmpty ? "Update" : "Continue",
                                onPressed: () {
                                  controller.createBillingToApi(
                                    context,
                                    cityName: companyVM.selectedCity,
                                    stateName: companyVM.selectedState,
                                    countryName: "India", // hardcoded
                                  );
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