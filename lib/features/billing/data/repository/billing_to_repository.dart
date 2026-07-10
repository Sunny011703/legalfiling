import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/billing/data/model/get_billing_to_model.dart';
import 'package:legalfiling/features/billing/view_model/billing_to_view_model.dart';
import 'package:provider/provider.dart';

class BillingToRepository {
  BaseApiServices baseApiServices =NetworkApiServices();

  Future<GetBillingModel?>getBillingToRepo(BuildContext context)async{
    try{
      final response=await baseApiServices.getGetApiResponse(ApiEndpoints.billingTo);
      if(response['success']==true){
        // ToastService.show(context, "GET DATA SUCCESS", type: ToastType.success);
      }else{
        ToastService.show(context, "GET DATA ERROR", type: ToastType.error);
      }
      return GetBillingModel.fromJson(response);
    }catch(e){
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, "Registration failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }

  Future<dynamic>createBillingToRepo(dynamic data,BuildContext context)async{
    try{
      final response=await baseApiServices.getPostApiResponse(ApiEndpoints.billingTo, data,
        headers: {
        "Content-Type":"application/json",
        "X-Type-Login": "LEGALFILING",
      },);
      if(response['success']==true){
        if (context.mounted) {
          context.read<BillingToViewModel>().getBillingToApi(context);
          context.pop();
        }
      }else{
        ToastService.show(context, response['message'], type: ToastType.error);
      }
      return response;

    }catch(e){
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, "Registration failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }

  Future<dynamic> deleteBillingToRepo(BuildContext context, {required String billingId}) async {
    try {
      final response = await baseApiServices.getDeleteApiResponse("${ApiEndpoints.billingTo}/$billingId", null,);

      if (!context.mounted) return response;

      if (response["success"] == true) {
        context.read<BillingToViewModel>().getBillingToApi(context);
        if (!context.mounted) return response;
        ToastService.show(context, response['message'], type: ToastType.success);
        debugPrint("✅ DELETE COMPANY SUCCESS => ${response["message"]}");
      } else {
        ToastService.show(context, response['message'], type: ToastType.error);
        debugPrint("❌ DELETE COMPANY FAILED => ${response["message"]}");
      }
      return response;
    } catch (e) {
      debugPrint("❌ DELETE COMPANY ERROR => $e");
      if (context.mounted) {
        ToastService.show(context, e.toString(), type: ToastType.error);
      }

      rethrow;
    }
  }


}