import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:legalfiling/core/helper/widget_helper/widget_helper.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:legalfiling/core/widgets/custom_buttom.dart';
import 'package:legalfiling/core/widgets/custom_text.dart';
import 'package:legalfiling/features/offline_screen/home/view_model/home_view_model.dart';
import 'package:legalfiling/routes/route_names.dart';
import 'package:legalfiling/widget/custom_header.dart';
import 'package:provider/provider.dart';
import 'package:flutter_html/flutter_html.dart';

class InvoiceTemplateScreen extends StatefulWidget {
  const InvoiceTemplateScreen({super.key});

  @override
  State<InvoiceTemplateScreen> createState() => _InvoiceTemplateScreenState();
}

class _InvoiceTemplateScreenState extends State<InvoiceTemplateScreen> {

  String renderTemplate(String htmlData) {
    htmlData = htmlData
        .replaceAll(RegExp(r'{{#if.*?}}'), '')
        .replaceAll(RegExp(r'{{\/if}}'), '')
        .replaceAll('{{company.name}}', 'Company Name')
        .replaceAll('{{company.address}}', 'Company Address')
        .replaceAll('{{company.city}}', 'City')
        .replaceAll('{{company.state}}', 'State')
        .replaceAll('{{company.phone}}', '9876543210')
        .replaceAll('{{company.email}}', 'company@email.com')
        .replaceAll(RegExp(r'{{[^}]+}}'), '');

    return """
<style>
*{
  word-break: keep-all !important;
  overflow-wrap: break-word !important;
  white-space: normal !important;
  writing-mode: horizontal-tb !important;
}

table{
  width:100% !important;
  border-collapse:collapse !important;
}

td,th{
  white-space:normal !important;
  word-break:normal !important;
}

img{
  max-width:100% !important;
  height:auto !important;
}
</style>

$htmlData
""";
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().getInvoiceTemplateApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final templateList = vm.getInvoiceTemplate?.data ?? [];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(
              title: "Legalfiling",
              subtitle: "Create and manage invoices professionally",
            ),

            Transform.translate(
              offset: const Offset(0, -50),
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

                    SizedBox(height: 25),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: "Invoice Template",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),

                    SizedBox(height: 15.h),
                    GridView.builder(
                      itemCount: templateList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16.h,
                        crossAxisSpacing: 16.w,
                        mainAxisExtent: 300.h,
                      ),
                      itemBuilder: (context, index) {
                        final html = templateList[index];

                        return InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  backgroundColor: const Color(0xffF8FAFC),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    text: html.name ?? "",
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.primary,
                                                  ),
                                                  SizedBox(height: 2.h),
                                                  CustomText(
                                                    text: "A4 Size",
                                                    fontSize: 12.sp,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () => Navigator.pop(context),
                                              child: Container(
                                                padding: EdgeInsets.all(6.w),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade200,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(Icons.close, size: 18.sp),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 12.h),
                                        const Divider(),
                                        SizedBox(height: 15.h),

                                        LayoutBuilder(
                                          builder: (context, constraints) {
                                            final isThermal =
                                            (html.layoutType ?? "").toLowerCase().contains("thermal");

                                            return FittedBox(
                                              fit: BoxFit.contain,
                                              alignment: Alignment.topCenter,
                                              child: SizedBox(
                                                width: isThermal ? 320 : 800,
                                                child: Html(
                                                  data: renderTemplate(html.htmlContent ?? ""),
                                                  style: {
                                                    "html": Style(
                                                      margin: Margins.zero,
                                                      padding: HtmlPaddings.zero,
                                                      width: Width.auto(),
                                                    ),
                                                    "body": Style(
                                                      margin: Margins.zero,
                                                      padding: HtmlPaddings.zero,
                                                      width: Width.auto(),
                                                      fontSize: FontSize(isThermal ? 12 : 10),
                                                    ),
                                                    "table": Style(
                                                      width: Width.auto(),
                                                    ),
                                                    "td": Style(
                                                      whiteSpace: WhiteSpace.normal,
                                                    ),
                                                    "th": Style(
                                                      whiteSpace: WhiteSpace.normal,
                                                    ),
                                                    "div": Style(
                                                      whiteSpace: WhiteSpace.normal,
                                                    ),
                                                    "p": Style(
                                                      whiteSpace: WhiteSpace.normal,
                                                    ),
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        SizedBox(height: 10.h),
                                        CustomText(
                                          text: "This is a live preview with sample data",
                                          color: AppColors.lightGrey,
                                          fontSize: 12.sp,
                                        ),
                                        SizedBox(height: 10.h),
                                        const Divider(),
                                        SizedBox(height: 15.h),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CustomButton(
                                                isOutlined: true,
                                                textColor: AppColors.primary,
                                                text: "Close",
                                                onPressed: () => Navigator.pop(context),
                                              ),
                                            ),
                                            SizedBox(width: 10.w),
                                            Expanded(
                                              child: CustomButton(
                                                text: "Select",
                                                onPressed: () {
                                                  context.push(RouteNames.generateBill);
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: AppColors.lightGrey.withOpacity(0.5),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(.04),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.all(8.w),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: SingleChildScrollView(
                                        physics: const NeverScrollableScrollPhysics(),
                                        child: Transform.scale(
                                          scale: 0.35,
                                          alignment: Alignment.topCenter,
                                          child: SizedBox(
                                            width: (html.layoutType ?? "").toLowerCase().contains("thermal") ? 320 : 900,
                                            child: Html(
                                              data: renderTemplate(
                                                html.htmlContent ?? "",
                                              ),
                                              style: {
                                                "html": Style(
                                                  margin: Margins.zero,
                                                  padding: HtmlPaddings.zero,
                                                ),
                                                "body": Style(
                                                  margin: Margins.zero,
                                                  padding: HtmlPaddings.zero,
                                                ),
                                                "table": Style(
                                                  width: Width.auto(),
                                                ),
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.all(12.w),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      CustomText(
                                        text: html.name ?? "Invoice Template",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                        maxLines: 1,
                                      ),

                                      SizedBox(height: 5.h),

                                      CustomText(
                                        text: "Professional Invoice Design",
                                        fontSize: 11.sp,
                                        color: Colors.grey.shade600,
                                      ),

                                      SizedBox(height: 10.h),

                                      Row(
                                        children: [

                                          Flexible(
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8.w,
                                                vertical: 4.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary.withOpacity(.08),
                                                borderRadius: BorderRadius.circular(20.r),
                                              ),
                                              child: Text(
                                                html.layoutType ?? "",
                                                style: TextStyle(
                                                  fontSize: 11.sp,
                                                  color: AppColors.primary,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),

                                          SizedBox(width: 8.w),

                                          InkWell(
                                            onTap: () {
                                              context.push(RouteNames.generateBill);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 14.w,
                                                vertical: 6.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                borderRadius: BorderRadius.circular(10.r),
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.check_circle_outline,
                                                    color: Colors.white,
                                                    size: 14.sp,
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  CustomText(
                                                    text: "Select",
                                                    fontSize: 11.sp,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}