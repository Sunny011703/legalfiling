import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/app_exceptions.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/network/token_service.dart';
import 'package:http_parser/http_parser.dart';

class NetworkApiServices extends BaseApiServices {
  late final Dio _dio;
  bool _isRefreshing = false;
  Dio? _refreshDio;

  NetworkApiServices() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        responseType: ResponseType.json,
        headers: {},
      ),
    );

    _refreshDio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    final cookieJar = CookieJar();
    _dio.interceptors.add(CookieManager(cookieJar));

    // ✅ REQUEST INTERCEPTOR - ADDED PRINT FOR EVERY REQUEST
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final isRefresh = options.path.contains('/refresh');
        final isLogin = options.path.contains('/login');

        if (!isRefresh && !isLogin) {
          final token = TokenService.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
        }

        // 🖨️ PRINT REQUEST DETAILS
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
        print("🚀 REQUEST: ${options.method} ${options.path}");
        print("📤 HEADERS: ${options.headers}");
        if (options.data != null) {
          // Pretty print JSON body
          try {
            final decoded = jsonDecode(options.data.toString());
            print("📤 BODY: ${JsonEncoder.withIndent('  ').convert(decoded)}");
          } catch (_) {
            print("📤 BODY: ${options.data}");
          }
        }
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

        handler.next(options);
      },
    ));

    // ✅ RESPONSE INTERCEPTOR - Extract refresh token
    _dio.interceptors.add(InterceptorsWrapper(
      onResponse: (response, handler) {
        final cookies = response.headers['set-cookie'];
        if (cookies != null && cookies.isNotEmpty) {
          for (var cookie in cookies) {
            if (cookie.startsWith('refreshToken=')) {
              final refreshToken = cookie.split(';')[0].split('=')[1];
              TokenService.refreshToken = refreshToken;
              print("✅ Refresh token extracted and saved from cookie");
              break;
            }
          }
        }

        // 🖨️ PRINT RESPONSE DETAILS
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
        print("✅ RESPONSE: ${response.statusCode} ${response.requestOptions.path}");
        // Print only first 500 chars of response to avoid huge logs
        String responseData = response.data.toString();
        if (responseData.length > 500) responseData = responseData.substring(0, 500) + "... (truncated)";
        print("📥 BODY: $responseData");
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

        handler.next(response);
      },
    ));

    // ✅ ERROR INTERCEPTOR - Fixed + Added Prints
    _dio.interceptors.add(InterceptorsWrapper(
      onError: (error, handler) async {
        // 🖨️ PRINT ERROR REQUEST DETAILS
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
        print("❌ ERROR REQUEST: ${error.requestOptions.method} ${error.requestOptions.path}");
        print("📤 HEADERS: ${error.requestOptions.headers}");
        if (error.requestOptions.data != null) {
          try {
            final decoded = jsonDecode(error.requestOptions.data.toString());
            print("📤 BODY: ${JsonEncoder.withIndent('  ').convert(decoded)}");
          } catch (_) {
            print("📤 BODY: ${error.requestOptions.data}");
          }
        }
        print("📥 ERROR STATUS: ${error.response?.statusCode}");
        print("📥 ERROR DATA: ${error.response?.data}");
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

        print("⚠️ onError - Status code: ${error.response?.statusCode}");
        print("⚠️ onError - Path: ${error.requestOptions.path}");

        final path = error.requestOptions.path;
        final isRefreshEndpoint = path.contains('/refresh');
        final isLoginEndpoint = path.contains('/login');

        if (isRefreshEndpoint) {
          print("❌ Refresh endpoint failed, clearing tokens...");
          await TokenService.clear();
          await cookieJar.deleteAll();
          return handler.next(error);
        }

        if (isLoginEndpoint) {
          print("❌ Login endpoint failed with 401");
          return handler.next(error);
        }

        if (error.response?.statusCode == 401) {
          if (_isRefreshing) {
            print("⏸️ Refresh already in progress, waiting...");
            await Future.delayed(const Duration(milliseconds: 500));
            try {
              final retryResponse = await _dio.fetch(error.requestOptions);
              return handler.resolve(retryResponse);
            } catch (e) {
              return handler.next(error);
            }
          }

          print("🔄 Attempting to refresh token...");
          _isRefreshing = true;

          try {
            final newToken = await _refreshToken();
            print("✅ Token refresh successful, retrying original request...");

            final requestOptions = error.requestOptions;
            requestOptions.headers["Authorization"] = "Bearer $newToken";
            final response = await _dio.fetch(requestOptions);
            print("✅ Retry successful!");
            _isRefreshing = false;
            return handler.resolve(response);
          } catch (e) {
            print("❌ Token refresh failed: $e");
            _isRefreshing = false;
            await TokenService.clear();
            await cookieJar.deleteAll();
            return handler.next(error);
          }
        }

        print("⚠️ Not a 401, passing error onward");
        handler.next(error);
      },
    ));
  }

  // ================= REFRESH TOKEN METHOD =================
  Future<String> _refreshToken() async {
    final refreshToken = TokenService.refreshToken;
    print("🔄 Refresh token value: $refreshToken");

    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception("No refresh token available");
    }

    try {
      final response = await _refreshDio!.post(
        ApiEndpoints.refreshTokenApi,
        data: {"refreshToken": refreshToken},
        options: Options(
          contentType: Headers.jsonContentType,
          headers: {
            "Content-Type": "application/json",
            "X-Type-Login": "LEGALFILING",
          },
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      print("🔄 Refresh status: ${response.statusCode}");
      print("🔄 Refresh body: ${response.data}");

      if (response.statusCode == 200) {
        final data = response.data;
        String? newAccessToken;

        if (data['success'] == true && data['data'] != null) {
          newAccessToken = data['data']['accessToken'];
          if (data['data']['refreshToken'] != null) {
            TokenService.refreshToken = data['data']['refreshToken'];
            print("✅ New refresh token saved");
          }
        } else if (data['accessToken'] != null) {
          newAccessToken = data['accessToken'];
          if (data['refreshToken'] != null) {
            TokenService.refreshToken = data['refreshToken'];
          }
        }
        print("----->> $data");

        if (newAccessToken != null && newAccessToken.isNotEmpty) {
          TokenService.accessToken = newAccessToken;
          print("✅ Access token saved successfully");
          return newAccessToken;
        } else {
          throw Exception("Access token not found in response: ${response.data}");
        }
      } else {
        throw Exception("Refresh API returned status ${response.statusCode}: ${response.data}");
      }
    } catch (e) {
      print("❌ Refresh error: $e");
      await TokenService.clear();
      rethrow;
    }
  }

  // ================= GET =================
  @override
  Future<Map<String, dynamic>> getGetApiResponse(String url) async {
    try {
      final response = await _dio.get(url);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ================= PATCH =================
  @override
  Future<Map<String, dynamic>> getPatchApiResponse(
      String url,
      dynamic data,
      ) async {
    try {
      final response = await _dio.patch(
        url,
        data: jsonEncode(data ?? {}),
        options: Options(contentType: Headers.jsonContentType),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ================= POST =================
  @override
  Future<Map<String, dynamic>> getPostApiResponse(String url, dynamic data, {Map<String, File>? files, Map<String, dynamic>? headers}) async {
    try {
      Response response;

      if (files != null) {
        final Map<String, dynamic> formDataMap = {};

        if (data is Map && data["data"] != null) {
          formDataMap["data"] = MultipartFile.fromString(
            data["data"],
            filename: "data.json",
            contentType: MediaType("application", "json"),
          );
        }

        for (var entry in files.entries) {
          formDataMap[entry.key] = await MultipartFile.fromFile(
            entry.value.path,
            filename: entry.value.path.split('/').last,
          );
        }

        response = await _dio.post(
          url,
          data: FormData.fromMap(formDataMap),
          options: Options(
            headers: {
              "X-Type-Login": "LEGALFILING",
            },
          ),
        );
      } else {
        final options = Options(
          contentType: Headers.jsonContentType,
          headers: headers,
        );
        response = await _dio.post(
          url, data: data ?? {},
          options: options,
        );
      }

      // 🖨️ (These are already printed by interceptors, but keep for extra info)
      print("🌍 URL => $url");
      print("📤 HEADERS => $headers");
      print("📤 BODY => $data");
      print("📥 STATUS => ${response.statusCode}");
      print("📥 RESPONSE => ${response.data}");

      return _handleResponse(response);
    } on DioException catch (e) {
      print("❌ DIO ERROR => ${e.response?.data}");
      throw _handleDioError(e);
    }
  }

  // ================= PUT =================
  @override
  Future<Map<String, dynamic>> getPutApiResponse(String url, dynamic data, {Map<String, File>? files}) async {
    try {
      Response response;

      if (files != null && files.isNotEmpty) {
        final Map<String, dynamic> formDataMap = {};

        if (data is Map) {
          formDataMap.addAll(Map<String, dynamic>.from(data));
        }

        for (var entry in files.entries) {
          formDataMap[entry.key] = await MultipartFile.fromFile(
            entry.value.path,
            filename: entry.value.path.split('/').last,
          );
        }

        response = await _dio.put(
          url, data: FormData.fromMap(formDataMap),
          options: Options(headers: {}),
        );
      } else {
        response = await _dio.put(
          url, data: jsonEncode(data ?? {}),
          options: Options(contentType: Headers.jsonContentType),
        );
      }
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ================= DELETE =================
  @override
  Future<Map<String, dynamic>> getDeleteApiResponse(String url, dynamic data) async {
    try {
      final response = await _dio.delete(
        url, data: data,
        options: Options(contentType: Headers.jsonContentType),
      );

      print("✅ STATUS CODE => ${response.statusCode}");
      print("✅ RESPONSE DATA => ${response.data}");

      return _handleResponse(response);
    } on DioException catch (e) {
      print("❌ DIO STATUS => ${e.response?.statusCode}");
      print("❌ DIO RESPONSE => ${e.response?.data}");
      print("❌ DIO MESSAGE => ${e.message}");
      throw FetchDataException(
        e.response?.data.toString() ?? e.message ?? "Server Error",
      );
    }
  }

  // ================= RESPONSE HANDLER =================
  Map<String, dynamic> _handleResponse(Response response) {
    final statusCode = response.statusCode;
    final data = response.data;

    switch (statusCode) {
      case 200:
      case 201:
        if (data is Map) {
          return Map<String, dynamic>.from(data);
        }
        return {"data": data};
      case 204: return {"data": {}};
      case 400:
        throw BadRequestException(_extractErrorMessage(data));
      case 401:
      case 403:
        throw UnauthorisedException(_extractErrorMessage(data));
      case 404:
        throw BadRequestException(_extractErrorMessage(data));
      case 500:
        throw FetchDataException(_extractErrorMessage(data));
      default:
        throw FetchDataException("Error: $statusCode");
    }
  }

  // ================= ERROR HANDLER =================
  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return FetchDataException("Timeout");
    }
    if (e.type == DioExceptionType.badResponse) {
      final message = _extractErrorMessage(e.response?.data);
      return FetchDataException(message ?? "Server error");
    }
    if (e.error is SocketException) {
      return FetchDataException("No Internet");
    }
    return FetchDataException(e.message ?? "Error");
  }

  String? _extractErrorMessage(dynamic errorData) {
    if (errorData is Map && errorData['message'] != null) {
      return errorData['message'];
    }
    return errorData?.toString();
  }
}