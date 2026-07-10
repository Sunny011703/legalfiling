import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:legalfiling/features/product/data/model/get_brand_model.dart';
import 'package:legalfiling/features/product/data/model/get_category_model.dart';
import 'package:legalfiling/features/product/data/model/get_product_model.dart';
import 'package:legalfiling/features/product/data/repository/product_repository.dart';

class ProductViewModel extends ChangeNotifier{
  bool isLoading=true;
  final myRepo=ProductRepository();

  GetProductModel?getProduct;
  GetCategoryModel?getCategory;
  GetBrandModel?getBrand;

  String?selectedCategory;
  String?selectedCategoryId;
  String?selectedBrand;
  String?selectedBrandId;

  String? selectedUnit;
  String formatQuantity(num? value) {
    if (value == null) return "0";
    return value % 1 == 0 ? value.toInt().toString() : value.toString();
  }

  TextEditingController categoryController=TextEditingController();
  TextEditingController categoryDescriptionController=TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController brandDescriptionController = TextEditingController();

  TextEditingController productNameController=TextEditingController();
  TextEditingController skuController=TextEditingController();
  TextEditingController hsnController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();
  TextEditingController itemNameController=TextEditingController();
  TextEditingController unitPriceController=TextEditingController();
  TextEditingController textPercentController=TextEditingController();
  TextEditingController stockQuantityController=TextEditingController();
  TextEditingController unitController=TextEditingController();
  TextEditingController batchNoController=TextEditingController();


  String? selectedProductId;
  String? selectedProductName;
  String? selectedProductItemId;
  String? selectedProductItemName;

  // ✅ Correct dropdown items for products (type: List<DropdownMenuItem<String>>)
  List<DropdownMenuItem<String>> get productDropdownItems {
    if (getProduct?.data == null) return [];
    return getProduct!.data!.map((product) {
      final name = product.name ?? '';
      return DropdownMenuItem<String>(
        value: name,
        child: Text(name),
      );
    }).toList();
  }

  // ✅ Dropdown items for product variants (items inside the selected product)
  List<DropdownMenuItem<String>> get productItemDropdownItems {
    if (getProduct?.data == null || selectedProductId == null) return [];
    final product = getProduct!.data!.firstWhere(
          (p) => p.id == selectedProductId,
      orElse: () => throw Exception('Product not found'),
    );
    if (product.items == null || product.items!.isEmpty) return [];
    return product.items!.map((item) {
      final label = item.itemName ?? 'Variant ${item.sequence}';
      return DropdownMenuItem<String>(
        value: item.id, // ✅ This is the productItemId
        child: Text(label),
      );
    }).toList();
  }


  // Reset variant selection when product changes
  void resetProductItemSelection() {
    selectedProductItemId = null;
    selectedProductItemName = null;
    notifyListeners();
  }

  Future<void>getProductApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      getProduct= await myRepo.getProductRepo(context);
    }catch(e){
      debugPrint("GET COMPANY LIST ERROR => $e");
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  Future<void>createProductApi(BuildContext context,{required String companyId})async{
    isLoading=true;
    notifyListeners();
    try{
      await myRepo.createProductRepo({
        "companyId":companyId,
        "categoryId":selectedCategoryId,
        "brandId":selectedBrandId,
        "name":productNameController.text.trim(),
        "skuCode":skuController.text.trim(),
        "hsnSacCode":hsnController.text.trim(),
        "unit":unitController.text.trim(),
        "description":descriptionController.text.trim(),
        "itemName":itemNameController.text.trim(),
        "batchNo":batchNoController.text.trim(),
        "unitPrice":unitPriceController.text.trim(),
        "taxPercent":textPercentController.text.trim(),
        "stockQuantity":stockQuantityController.text.trim(),
        // "description":""

      }, context);
    }catch(e){
      debugPrint("GET COMPANY LIST ERROR => $e");
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  void resetCategoryData() {
    getCategory = null;
    selectedCategory = null;
    notifyListeners();
  }

  List<BrandData> get uniqueBrands {
    if (getBrand?.data == null) return [];
    final seen = <String>{};
    return getBrand!.data!.where((brand) {
      final key = brand.name ?? '';
      if (seen.contains(key)) return false;
      seen.add(key);
      return true;
    }).toList();
  }

  Future<void> createCategoryApi(BuildContext context, {required String companyId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.createCategoryRepo(
        {
          "companyId": companyId,
          "name": categoryController.text.trim(),
          "description": categoryDescriptionController.text.trim(),
        },
        context,
      );
    } catch (e) {
      debugPrint("--->> CATEGORY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getCategoryApi(BuildContext context, {String? companyId}) async {
    isLoading = true;
    notifyListeners();
    try {
      getCategory = await myRepo.getCategoryRepo(context, companyId: companyId);
    } catch (e) {
      debugPrint("--->> CATEGORY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void>getBrandApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      getBrand=await myRepo.getBrandRepo(context);
    }catch(e){
      debugPrint("--->> CATEGORY ERROR => $e");
    }finally{
      isLoading=false;
      notifyListeners();
    }

  }

  Future<void> createBrandApi(BuildContext context, {required String companyId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.createBrandRepo(
        {
          "companyId": companyId,
          "name": brandController.text.trim(),
          "description": brandDescriptionController.text.trim(),
        },
        context,
      );
    } catch (e) {
      debugPrint("--->> CATEGORY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void> deleteProductApi(BuildContext context, {required String productId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.deleteProductRepo(context, productId: productId);
    } catch (e) {
      debugPrint("DELETE COMPANY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }




}