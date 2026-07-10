import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/companies/data/model/get_company_list_model.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:provider/provider.dart';

class CompanyRepository {
  final BaseApiServices baseApiServices = NetworkApiServices();

  Future<dynamic> createCompanyRepo(dynamic data, Map<String, File>? files, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(ApiEndpoints.companyALlApi, data, files: files,
        headers: {
          "Content-Type":"application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );

      if (response["success"] == true) {
        ToastService.show(context, response['message'], type: ToastType.success);
        await MySharedPreferences.saveCompanyId(response['data']['id'].toString());

        print("Saved Company ID => ${MySharedPreferences.getCompanyId()}");
        context.pop();
        debugPrint("✅ CREATE COMPANY REPO SUCCESS => ${response["message"]}");
      } else {
        ToastService.show(context, response['message'], type: ToastType.error);
        debugPrint("❌ CREATE COMPANY REPO FAILED => ${response["message"]}");
      }
      return response;
    } catch (e) {
      debugPrint("❌ CREATE COMPANY REPO ERROR => $e");
      ToastService.show(context, "CREATE failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }

  Future<GetCompanyListModel?> getCompanyListRepo(BuildContext context) async {
    try {
      final response = await baseApiServices.getGetApiResponse(ApiEndpoints.companyALlApi);
      if (response["success"] == true) {
        debugPrint("✅ GET COMPANY LIST SUCCESS");
        return GetCompanyListModel.fromJson(response);
      } else {
        debugPrint("❌ GET COMPANY LIST FAILED => ${response["message"]}");
        ToastService.show(context, response["message"] ?? "Something went wrong", type: ToastType.error);
        return null;
      }
    } catch (e) {
      debugPrint("❌ GET COMPANY LIST ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);

      rethrow;
    }
  }

  Future<dynamic> deleteCompanyRepo(BuildContext context, {required String companyId}) async {
    try {
      final response = await baseApiServices.getDeleteApiResponse("${ApiEndpoints.companyALlApi}/$companyId", null,);

      if (!context.mounted) return response;

      if (response["success"] == true) {
        await context.read<CompanyViewModel>().getCompanyListApi(context);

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