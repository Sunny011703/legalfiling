import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndpoints {
  static String get baseUrl => dotenv.env['BASE_URL']!;
  static String get fileBaseUrl => dotenv.env['FILE_BASE_URL']!;
  // static String fileBaseUrl = "https://hrms-hg-assets.s3.us-east-2.amazonaws.com/";

  //----------------->> auth api ------>.

  static final register="$baseUrl/api/v1/auth/register";
  static final login="$baseUrl/api/v1/auth/login";
  static final refreshTokenApi="$baseUrl/api/v1/auth/refresh";
  static final getTemplate="$baseUrl/api/v1/legalfiling/template";
  static final companyALlApi="$baseUrl/api/v1/legalfiling/company";
  static final product="$baseUrl/api/v1/legalfiling/inventory/product";
  static final category="$baseUrl/api/v1/legalfiling/inventory/category";
  static final brand="$baseUrl/api/v1/legalfiling/brand";
  static final billingTo="$baseUrl/api/v1/legalfiling/customer";
  static final catalog="https://api.annapurameal.com/api/v1/legalfiling/catalog";
  static final createInvoice="$baseUrl/api/v1/legalfiling/invoice";
  static final dashBoard="$baseUrl/api/v1/legalfiling/analytics/dashboard";

}