import 'dart:io';

abstract class BaseApiServices {

  Future<Map<String, dynamic>> getGetApiResponse(String url);

  Future<Map<String, dynamic>> getPostApiResponse(
      String url,
      dynamic data, {
        Map<String, File>? files, required Map<String, String> headers,
      });

  Future<Map<String, dynamic>> getPutApiResponse(
      String url,
      dynamic data, {
        Map<String, File>? files,
      });

  Future<Map<String, dynamic>> getPatchApiResponse(
      String url,
      dynamic data,
      );

  Future<Map<String, dynamic>> getDeleteApiResponse(
      String url,
      dynamic data,
      );
}