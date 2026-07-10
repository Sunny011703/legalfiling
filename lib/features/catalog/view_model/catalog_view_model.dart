import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:legalfiling/features/catalog/data/model/get_catalog_item_model.dart';
import 'package:legalfiling/features/catalog/data/repositroy/catalog_repositroy.dart';

class CatalogViewModel extends ChangeNotifier {
  bool isLoading = false;
  final myRepo = CatalogRepository();
  GetCatalogItemModel?getCatalogItem;

  TextEditingController catalogNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  String? selectedCatalog;
  String? selectedCatalogId;
  List<Map<String, dynamic>> catalogItems = [];

  String? tempProductId;
  String? tempProductItemId;
  String? tempProductName;
  double tempPrice = 0;
  double tempTaxPercent = 0;
  int tempQuantity = 1;

  void addItem() {
    if (tempProductId == null || tempProductItemId == null) {
      debugPrint("Product not selected");
      return;
    }

    final item = {
      "productId": tempProductId,
      "productItemId": tempProductItemId,
      "quantity": tempQuantity,
      "overridePrice": tempPrice,
      "overrideTaxPercent": tempTaxPercent,
      "sequence": catalogItems.length + 1,
      "active": true,
    };

    catalogItems.add(item);

    debugPrint("Added Item => ${jsonEncode(item)}");
    debugPrint("All Items => ${jsonEncode(catalogItems)}");

    notifyListeners();
  }

  void removeItem(int index) {
    catalogItems.removeAt(index);

    for (int i = 0; i < catalogItems.length; i++) {
      catalogItems[i]["sequence"] = i + 1;
    }

    notifyListeners();
  }

  Future<void> createCatalogApi(BuildContext context, {required String? companyId}) async {

    if (catalogNameController.text.trim().isEmpty) {
      return;
    }

    final body = {
      "companyId": companyId,
      "name": catalogNameController.text.trim(),
      "description": descriptionController.text.trim(),
      "items": catalogItems,
    };

    debugPrint("BODY => ${jsonEncode(body)}");

    isLoading = true;
    notifyListeners();

    try {
      await myRepo.createCatalogRepo(body, context);
      catalogNameController.clear();
      descriptionController.clear();
      catalogItems.clear();

      notifyListeners();

    } catch (e) {
      debugPrint("ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void>getCatalogApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      getCatalogItem=await myRepo.getCatalogRepo(context);
    }catch(e){
      debugPrint("ERROR => $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteCatalogApi(BuildContext context, {required String catalogId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.deleteCatalogRepo(context, catalogId: catalogId);
    } catch (e) {
      debugPrint("DELETE COMPANY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}