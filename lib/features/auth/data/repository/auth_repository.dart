import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/network/token_service.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/routes/route_names.dart';

class AuthRepository {
  final BaseApiServices baseApiServices = NetworkApiServices();

  Future<dynamic> registerRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(ApiEndpoints.register, data,
        headers: {
          "Content-Type":"application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );
      if(response["success"] == true){
        ToastService.show(context, "${response["message"]}", type: ToastType.success);
        context.pop();
        debugPrint("✅ REGISTER REPO SUCCESS => ${response["message"]}");
      } else {
        ToastService.show(context, '${response["message"]}', type: ToastType.error);
      }
      return response;
    } catch (e) {
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, "Registration failed: ${e.toString()}", type: ToastType.error);
      rethrow;
    }
  }

  Future<dynamic> loginRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.login,
        data, headers: {
        "Content-Type": "application/json",
        "X-Type-Login": "LEGALFILING",
      },
      );

      if (response["success"] == true) {
        final accessToken = response['data']['accessToken'];
        TokenService.accessToken = accessToken;
        await MySharedPreferences.saveToken(accessToken);
        print("✅ Access token saved");

        String? refreshToken;
        if (response['data']['refreshToken'] != null) {
         var refreshToken = response['data']['refreshToken'];
          TokenService.refreshToken = refreshToken;
          await MySharedPreferences.saveRefreshToken(refreshToken);
          print("✅ Refresh token saved from response body");
        }
        print("🔐 Login Success - Access: ${accessToken != null}, Refresh: ${refreshToken != null}");

        context.go(RouteNames.mainHome);
        debugPrint("✅ LOGIN REPO SUCCESS => ${response["message"]}");
      } else {
        ToastService.show(context, response['message'] ?? "Login failed", type: ToastType.error);
      }
      return response;
    } catch (e) {
      debugPrint("❌ REPO ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

  Future<void> refreshTokenRepo() async {
    try {
      final refreshToken = TokenService.refreshToken;
      print("🔄 Refreshing token with: $refreshToken");

      if (refreshToken == null || refreshToken.isEmpty) {
        throw Exception("No refresh token available. Please login again.");
      }

      final response = await baseApiServices.getPostApiResponse(
        ApiEndpoints.refreshTokenApi,
        {"refreshToken": refreshToken},
        headers: {
          "Content-Type": "application/json",
          "X-Type-Login": "LEGALFILING",
        },
      );

      print("🔄 Refresh response: ${response['success']}");

      if (response['success'] == true) {
        final newAccessToken = response['data']['accessToken'];
        TokenService.accessToken = newAccessToken;
        await MySharedPreferences.saveToken(newAccessToken);
        print("✅ New access token saved");

        if (response['data']['refreshToken'] != null) {
          final newRefreshToken = response['data']['refreshToken'];
          TokenService.refreshToken = newRefreshToken;
          await MySharedPreferences.saveRefreshToken(newRefreshToken);
          print("✅ New refresh token saved");
        }
      } else {
        throw Exception(response['message'] ?? "Refresh token failed");
      }
    } catch (e) {
      debugPrint("❌ REFRESH REPO ERROR => $e");
      await TokenService.clear();
      rethrow;
    }
  }
}