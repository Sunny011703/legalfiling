import 'package:flutter/cupertino.dart';
import 'package:legalfiling/features/home/data/model/get_home_dash_board_model.dart';
import '../data/repository/home_repository.dart';

class HomeDashBoardViewModel extends ChangeNotifier{
  bool isLoading=true;
  final myRepo=HomeRepository();
  GetDashBoardModel?getDashBoard;

  Future<void>getDashBoardApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      getDashBoard=await myRepo.getDashBoardRepo(context);
    }catch(e){
      debugPrint("GET COMPANY LIST ERROR => $e");
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }
}