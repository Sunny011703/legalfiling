import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_dropdown.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/core/widgets/custom_textfield.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/widget/custom_card_container.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:legalfiling/widget/custom_uploadBox.dart';
import 'package:provider/provider.dart';

class CreateCompanyScreen extends StatefulWidget {
  const CreateCompanyScreen({super.key,required this.companyId});
  final String companyId;

  @override
  State<CreateCompanyScreen> createState() => _CreateCompanyScreenState();
}

class _CreateCompanyScreenState extends State<CreateCompanyScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final vm = context.read<CompanyViewModel>();
      await vm.loadCountries();
      if (widget.companyId == "0") {
        vm.clearData();
        return;}
      await vm.getCompanyListApi(context);
      if (widget.companyId.isNotEmpty) {
        await vm.setData(widget.companyId);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final companyVM = context.watch<CompanyViewModel>();

    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          context.read<CompanyViewModel>().getCompanyListApi(context);
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            CustomHeader(
              height: 130.h,
              isBack: true,
              title: "Create Company",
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
                                CustomTextField(
                                  labelText: "COMPANY NAME",
                                  hintText: "Enter Company Name",
                                  isRequired: true,
                                  keyboardType: TextInputType.name,
                                  controller: companyVM.nameController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "EMAIL",
                                  hintText: "Enter email Id",
                                  keyboardType: TextInputType.emailAddress,
                                  isRequired: true,
                                  controller: companyVM.emailController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "PHONE",
                                  hintText: "Enter phone number",
                                  isRequired: true,
                                  keyboardType: TextInputType.phone,
                                  controller: companyVM.phoneController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "GST",
                                  hintText: "Enter GST number",
                                  keyboardType: TextInputType.text,
                                  isRequired: false,
                                  controller: companyVM.gstNumberController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "PAN",
                                  hintText: "Enter PAN number",
                                  keyboardType: TextInputType.text,
                                  isRequired: false,
                                  controller: companyVM.panNumberController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "WEBSITE",
                                  hintText: "https://www.example.com",
                                  isRequired: false,
                                  controller: companyVM.websiteController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "ADDRESS",
                                  hintText: "Enter company address",
                                  keyboardType: TextInputType.text,
                                  isRequired: true,
                                  controller: companyVM.addressController,
                                ),
                                SizedBox(height: 10.h),
                                CustomTextField(
                                  labelText: "POSTAL CODE",
                                  hintText: "Enter postal code",
                                  keyboardType: TextInputType.number,
                                  isRequired: false,
                                  controller: companyVM.postalCodeController,
                                ),
                                SizedBox(height: 10.h),
      
                                CustomDropdown(
                                  items: companyVM.countries
                                      .map(
                                        (country) => DropdownMenuItem<String>(
                                      value: country,
                                      child: Text(country),
                                    ),
                                  )
                                      .toList(),
                                  labelText: "COUNTRY",
                                  hintText: "Select Country",
                                  isRequired: true,
                                  value: companyVM.selectedCountry,
                                  onChanged: (value) async {
                                    FocusManager.instance.primaryFocus?.unfocus();
      
                                    if (value != null) {
                                      await companyVM.onCountryChanged(value);
                                    }
                                  },
                                ),
      
                                SizedBox(height: 10.h),
      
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
                                SizedBox(height: 15.h),
      
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomUploadBox(
                                        title: "COMPANY LOGO",
                                        isRequired: true,
                                        subTitle: "PNG, JPG up to 5 MB",
                                        onTap: () {
                                          context.read<CompanyViewModel>().pickImage(context, true);
                                        },
                                        child: companyVM.logoFile != null
                                            ? ClipRRect(
                                          borderRadius: BorderRadius.circular(12.r),
                                          child: Image.file(
                                            companyVM.logoFile!,
                                            height: 120.h,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                            : null,
                                      ),
                                    ),
      
                                    SizedBox(width: 10.w),
      
                                    Expanded(
                                      child: CustomUploadBox(
                                        title: "SIGNATURE IMAGE",
                                        isRequired: true,
                                        subTitle: "PNG, JPG up to 5 MB",
                                        onTap: () {
                                          context.read<CompanyViewModel>().pickImage(context, false);
                                        },
                                        child: companyVM.signatureFile != null
                                            ? ClipRRect(
                                          borderRadius: BorderRadius.circular(12.r),
                                          child: Image.file(
                                            companyVM.signatureFile!,
                                            height: 120.h,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                            : null,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                CustomButton(
                                  // isLoading: companyVM.isLoading,
                                  text: widget.companyId != null ? "Update" : "Continue",
                                  onPressed: () {
                                    companyVM.createCompanyApi(context);
                                    // context.push(RouteNames.billDetails);
                                  },
                                ),
                                SizedBox(height: 10.h),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}