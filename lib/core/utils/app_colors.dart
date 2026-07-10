import 'package:flutter/material.dart';
import 'package:legalfiling/core/services/local_storage_service.dart';

class AppColors {

  static Color get primary {
    final hex = LocalStorageService.getCompanyColor();

    if (hex != null && hex.isNotEmpty) {
      return _hexToColor(hex);
    }
    return const Color(0xFF022A5E);
  }

  static Color _hexToColor(String hex) {
    hex = hex.replaceAll("#", "");
    return Color(int.parse("0xFF$hex"));
  }

  // ================= बाकी static colors =================

  static const primaryColor = Color(0xFF0A2A6C);
  static const lightPrimary = Color(0xFFCCFAF9);

  static const background = Color(0xffF4F7FC);
  static const backgroundColor = Colors.black;
  static const scaffoldBg = Color(0xFFF8F9FA);
  static const lightTealBg = Color(0xffDCF7FC);
  static const white0 = Color(0xFFF9FBFD);
  static const white1 = Color(0xFFF9FAFB);

  // Card Colors
  static const cardOrange = Color(0xFFFFA726);
  static const cardBlue = Color(0xFF29B6F6);

  // Text Colors
  static const textDark = Colors.black87;
  static const textGray = Color(0xFF777777);
  static const textSub = Color(0xff455167);
  static const textGrey = Color(0xff6B7280);

  // Basic Colors
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const black54 = Color(0x8A000000);
  static const black87 = Color(0xDD000000);
  static const grey = Color(0xFF808080);
  static const transparent = Colors.transparent;

  // Red & Error
  static const red = Color(0xFFF44336);
  static const darkRed = Color(0xFFD32F2F);
  static const lightRed = Color(0xFFFFF2F2);
  static const lightError = Color(0xFFFFF4F4);

  // Orange & Yellow
  static const orange = Color(0xFFFF9800);
  static const lightOrange = Color(0xFFFEF3C7);
  static const darkOrange = Color(0xFFD66A00);
  static const brown = Color(0xFFA1660F);
  static const lightCream = Color(0xFFFCEFDC);
  static const vividOrange = Color(0xFFF96200);
  static const lightYellow = Color(0xFFFEFCE8);
  static const yellow = Color(0xFFFACC15);
  static const lightYellow2 = Color(0xFFFFFBE6);
  static const lightYellow3 = Color(0xFFFDEFAA);

  // Green Colors
  static const green = Color(0xFF4CAF50);
  static const green1 = Color(0xFF059669);
  static const lightGreen1 = Color(0xFFD1FAE5);
  static const darkGreen = Color(0xFF0E9647);
  static const lightGreen = Color(0xFFEBFFF4);
  static const lightGreen2 = Color(0xFF10B981);
  static const greenDark = Color(0xFF16A34A);
  static const blue = Color(0xFF4C46FA);

  static const lightBlue = Color(0xFFF7F6FF);
  static const cyanIcon = Colors.cyan;
  static const royalPurple = Color(0xFF8A08A1);
  static const lightLavender = Color(0xFFFADDFF);

  static const border = Color(0xFFE5EAF2);
  static const border1 = Color(0xFFF3F4F6);
  static const cardBorder = Color(0xFFEEEEEE);
  static const lineColor = Color(0xFFE5EAF2);

  static const lightGrayBlue = Color(0xFFCBCED4);
  static const darkSlateBlue = Color(0xFF1E293B);
  static const blackBlue = Color(0xFF111827);
  static const lightGrey = Color(0xFF374151);
  static const greyNull = Color(0xFF9CA3AF);
  static const slateGray = Color(0xFF64748B);
  static const deActiveColor = Color(0xFFC3C3C3);
  static const progressIndicator = Color(0xFFd4dbe3);
}