import 'package:flutter/cupertino.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/offline_screen/home/data/get_invoice_templat_model.dart';

class HomeRepository {
  BaseApiServices baseApiServices=NetworkApiServices();

  Future<GetInvoiceTemplateModel?> getInvoiceTemplateRepo(BuildContext context) async {
    try {
      final response = await baseApiServices.getGetApiResponse(ApiEndpoints.getTemplate);
      if (response['success'] == true) {
        ToastService.show(context, "Invoice template loaded successfully", type: ToastType.success);
      } else {
        ToastService.show(context, response['message'] ?? "Failed to load invoice template", type: ToastType.error);
      }
      print("✅ API RESPONSE => $response");
      return GetInvoiceTemplateModel.fromJson(response);
    } catch (e) {
      print("❌ REPO ERROR => $e");
      ToastService.show(context, "Something went wrong. Please try again.", type: ToastType.error);
      return null;
    }
  }
}