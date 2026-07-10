import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/product/data/model/get_brand_model.dart';
import 'package:legalfiling/features/product/data/model/get_category_model.dart';
import 'package:legalfiling/features/product/data/model/get_product_model.dart';
import 'package:provider/provider.dart';

class ProductRepository {
  BaseApiServices baseApiServices = NetworkApiServices();

  // 🔥 GET PRODUCT
  Future<GetProductModel?> getProductRepo(BuildContext context) async {
    try {
      final response = await baseApiServices.getGetApiResponse(ApiEndpoints.product);
      if (response['success'] == true) {
        return GetProductModel.fromJson(response);
      } else {
        String errorMessage = response['message'] ?? "Failed to get products";
        ToastService.show(context, errorMessage, type: ToastType.error);
        return null;
      }
    } catch (e) {
      debugPrint("❌ GET PRODUCT LIST ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  // 🔥 CREATE PRODUCT - With Items
  Future<dynamic> createProductRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.product,
        data,
        headers: {
          "Content-Type": "application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );

      debugPrint("📥 CREATE PRODUCT RESPONSE: $response");

      if (response['success'] == true) {
        ToastService.show(context, "Product created successfully! 🎉", type: ToastType.success);
        if (context.mounted) {
          context.pop();
        }
      } else {
        String errorMessage = "Failed to create product";
        if (response['error'] != null) {
          if (response['error'] is Map) {
            errorMessage = response['error']['message'] ?? errorMessage;
          } else if (response['error'] is String) {
            errorMessage = response['error'];
          }
        } else if (response['message'] != null) {
          errorMessage = response['message'];
        }
        ToastService.show(context, errorMessage, type: ToastType.error);
      }
      return response;
    } catch (e) {
      debugPrint("❌ CREATE PRODUCT ERROR => $e");
      ToastService.show(context, "Failed to create product: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }

  // 🔥 GET CATEGORY
  Future<GetCategoryModel?> getCategoryRepo(BuildContext context, {String? companyId}) async {
    try {
      final response = await baseApiServices.getGetApiResponse(
          "${ApiEndpoints.category}?companyId=$companyId"
      );
      if (response['success'] == true) {
        return GetCategoryModel.fromJson(response);
      } else {
        String errorMessage = response['message'] ?? "Failed to get categories";
        ToastService.show(context, errorMessage, type: ToastType.error);
        return null;
      }
    } catch (e) {
      debugPrint("❌ GET CATEGORY ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  // 🔥 CREATE CATEGORY
  Future<dynamic> createCategoryRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.category,
        data,
        headers: {
          "Content-Type": "application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );

      if (response['success'] == true) {
        ToastService.show(context, response['message'] ?? "Category created successfully!", type: ToastType.success);
        if (context.mounted) {
          context.pop();
        }
      } else {
        String errorMessage = response['message'] ?? "Failed to create category";
        ToastService.show(context, errorMessage, type: ToastType.error);
      }
      return response;
    } catch (e) {
      debugPrint("❌ CREATE CATEGORY ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  // 🔥 GET BRAND
  Future<GetBrandModel?> getBrandRepo(BuildContext context) async {
    try {
      final response = await baseApiServices.getGetApiResponse(ApiEndpoints.brand);
      if (response['success'] == true) {
        return GetBrandModel.fromJson(response);
      } else {
        String errorMessage = response['message'] ?? "Failed to get brands";
        ToastService.show(context, errorMessage, type: ToastType.error);
        return null;
      }
    } catch (e) {
      debugPrint("❌ GET BRAND ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  // 🔥 CREATE BRAND
  Future<dynamic> createBrandRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.brand,
        data,
        headers: {
          "Content-Type": "application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );

      if (response['success'] == true) {
        ToastService.show(context, response['message'] ?? "Brand created successfully!", type: ToastType.success);
        if (context.mounted) {
          context.pop();
        }
      } else {
        String errorMessage = response['message'] ?? "Failed to create brand";
        ToastService.show(context, errorMessage, type: ToastType.error);
      }
      return response;
    } catch (e) {
      debugPrint("❌ CREATE BRAND ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  Future<dynamic> deleteProductRepo(BuildContext context, {required String productId}) async {
    try {
      final response = await baseApiServices.getDeleteApiResponse("${ApiEndpoints.product}/$productId", null,);

      if (!context.mounted) return response;

      if (response["success"] == true) {
        // context.read<BillingToViewModel>().getBillingToApi(context);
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