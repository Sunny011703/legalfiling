import 'package:flutter/cupertino.dart';
import 'package:legalfiling/features/home/data/model/get_home_dash_board_model.dart';
import 'package:legalfiling/features/offline_screen/home/data/get_invoice_templat_model.dart';
import 'package:legalfiling/features/offline_screen/home/data/repo_home.dart';

class HomeViewModel extends ChangeNotifier{
  bool isLoading=false;
  final myRepo=HomeRepository();
  GetInvoiceTemplateModel?getInvoiceTemplate;
  GetDashBoardModel?getDashBoard;

  Future<void>getInvoiceTemplateApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      final response=await myRepo.getInvoiceTemplateRepo(context);
      if(response!=null){
        getInvoiceTemplate=response;
      }
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }
}