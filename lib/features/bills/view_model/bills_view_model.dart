import 'dart:math';
import 'package:flutter/material.dart';
import 'package:legalfiling/features/bills/data/model/get_invoice_model.dart';
import 'package:legalfiling/features/bills/data/repository/bills_repository.dart';

class BillsViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isAmountSelected = true;
  final myRepo = BillsRepository();
  GetInvoiceModel? getInvoice;
  TextEditingController invoiceNumberController = TextEditingController();
  TextEditingController discountController = TextEditingController(text: "0");

  BillsViewModel() {
    generateInvoiceNumber();
  }

  void generateInvoiceNumber() {
    final year = DateTime.now().year;
    final random = Random().nextInt(900) + 100;

    invoiceNumberController.text = "INV-$year-$random";
    notifyListeners();
  }

  Future<void> getInvoiceApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      getInvoice = await myRepo.getInvoiceRepo(context);
    } catch (e) {
      debugPrint("❌ GET INVOICE ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createInvoiceApi(BuildContext context, Map<String, dynamic> data) async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await myRepo.createInvoiceRepo(data, context);
      if (response != null && response['success'] == true) {
        // Success is handled in the repository via Toast and context.pop()
      }
    } catch (e) {
      debugPrint("❌ CREATE INVOICE ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  String formatInvoiceDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];
      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (_) {
      return dateStr; // fallback
    }
  }
}
