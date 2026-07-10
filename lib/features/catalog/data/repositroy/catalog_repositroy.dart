import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/catalog/data/model/get_catalog_item_model.dart';
import 'package:legalfiling/features/catalog/view_model/catalog_view_model.dart';
import 'package:provider/provider.dart';

class CatalogRepository {
  BaseApiServices baseApiServices =NetworkApiServices();

  Future<dynamic>createCatalogRepo(dynamic data,BuildContext context)async{
    try{
      final response=await baseApiServices.getPostApiResponse(ApiEndpoints.catalog, data, headers: {
        "Content-Type":"application/json",
        "X-Type-Login": "LEGALFILING",
      },);
      if(response['success']==true){
        // ToastService.show(context, response['message'], type: ToastType.success);
        context.read<CatalogViewModel>().getCatalogApi(context);
        context.pop();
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


  Future<GetCatalogItemModel?>getCatalogRepo(BuildContext context)async{
    try{
      final response=await baseApiServices.getGetApiResponse(ApiEndpoints.catalog);
      if(response['success']==true){

        // ToastService.show(context, "Get Catalog Data", type: ToastType.success);
      }else{
        ToastService.show(context, "Error catalog Data", type: ToastType.error);
      }
      return GetCatalogItemModel.fromJson(response);
    }catch(e){
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, "Registration failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }


  Future<dynamic> deleteCatalogRepo(BuildContext context, {required String catalogId}) async {
    try {
      final response = await baseApiServices.getDeleteApiResponse("${ApiEndpoints.catalog}/$catalogId", null,);

      if (!context.mounted) return response;

      if (response["success"] == true) {
        // await context.read<CompanyViewModel>().getCompanyListApi(context);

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