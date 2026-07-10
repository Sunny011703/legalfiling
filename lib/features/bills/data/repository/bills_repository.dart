import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/bills/data/model/get_invoice_model.dart';

class BillsRepository {
  BaseApiServices baseApiServices = NetworkApiServices();


  Future<dynamic> createInvoiceRepo(dynamic data, BuildContext context) async {
    try {
      final Map<String, dynamic> formData = {
        "data": jsonEncode(data),
      };

      // Create a dummy file to satisfy the backend's required 'file' part
      final File dummyFile = File('${Directory.systemTemp.path}/dummy.pdf');
      if (!dummyFile.existsSync()) {
        dummyFile.createSync();
        dummyFile.writeAsStringSync("dummy content");
      } else if (dummyFile.lengthSync() == 0) {
        dummyFile.writeAsStringSync("dummy content");
      }

      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.createInvoice, 
        formData, 
        files: <String, File>{"file": dummyFile},
        headers: {
          "X-Type-Login": "LEGALFILING",
        },
      );
      if (response["success"] == true) {
        ToastService.show(context, response["message"], type: ToastType.success);
        context.pop();
      } else {
        ToastService.show(context, response["message"], type: ToastType.error);
      }
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<GetInvoiceModel?>getInvoiceRepo(BuildContext context)async{
    try{
      final response=await baseApiServices.getGetApiResponse(ApiEndpoints.createInvoice);
      if(response['success']==true){
        // ToastService.show(context, "GET DATA SUCCESS", type: ToastType.success);
      }else{
        ToastService.show(context, "GET DATA ERROR", type: ToastType.error);
      }
      return GetInvoiceModel.fromJson(response);
    }catch(e){
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, "Registration failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }
}