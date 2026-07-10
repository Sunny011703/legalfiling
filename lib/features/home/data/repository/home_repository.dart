import 'package:flutter/cupertino.dart';
import 'package:legalfiling/core/api/api_endpoints.dart';
import 'package:legalfiling/core/network/api_service.dart';
import 'package:legalfiling/core/network/base_api_service.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/home/data/model/get_home_dash_board_model.dart';

class HomeRepository {
  BaseApiServices baseApiServices=NetworkApiServices();


  Future<GetDashBoardModel?>getDashBoardRepo(BuildContext context)async{
    try{
      final response=await baseApiServices.getGetApiResponse(ApiEndpoints.dashBoard);
      if(response['success']==true){
        // ToastService.show(context, response['message'], type: ToastType.success);
      }else{
        ToastService.show(context, response['message'], type: ToastType.error);
      }
      return GetDashBoardModel.fromJson(response);
    }catch(e){
      debugPrint("❌ GET BRAND ERROR => $e");
      ToastService.show(context, e.toString(), type: ToastType.error);
      rethrow;
    }
  }

}