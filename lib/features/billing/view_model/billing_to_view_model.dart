import 'package:country_state_city/country_state_city.dart';
import 'package:flutter/cupertino.dart';
import 'package:legalfiling/core/services/session_manager.dart';
import 'package:legalfiling/features/billing/data/model/get_billing_to_model.dart';
import 'package:legalfiling/features/billing/data/repository/billing_to_repository.dart';
import 'package:provider/provider.dart';
import 'package:legalfiling/features/companies/view_model/company_view_model.dart';
import 'package:legalfiling/core/utils/toast_service.dart';

class BillingToViewModel extends ChangeNotifier{
  bool isLoading=false;
  GetBillingModel?getBilling;
  final myRepo=BillingToRepository();

  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController phoneController=TextEditingController();
  TextEditingController addressController=TextEditingController();
  TextEditingController gstNumberController=TextEditingController();
  TextEditingController postalController=TextEditingController();
  String? selectedCustomer;
  String? selectedCustomerId;

  List<String> states = [];
  List<String> cities = [];

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  Future<void>getBillingToApi(BuildContext context)async{
    isLoading=true;
    notifyListeners();
    try{
      getBilling=await myRepo.getBillingToRepo(context);
    }catch(e){
      debugPrint("❌ LOGIN ERROR => $e");
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  void clearData() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    addressController.clear();
    gstNumberController.clear();
    postalController.clear();
    selectedState = null;
    selectedCity = null;
  }

  Future<void> setData(String billingId) async {
    if (billingId.isEmpty) {
      clearData();
      return;
    }
    try {
      final billing = getBilling?.data?.firstWhere((e) => e.id.toString() == billingId);
      if (billing == null) return;
    nameController.text = billing.name ?? "";
    gstNumberController.text = billing.gstNumber ?? "";
    phoneController.text = billing.phone ?? "";
    emailController.text = billing.email ?? "";
    addressController.text = billing.address ?? "";
    gstNumberController.text=billing.gstNumber??"";
    postalController.text=billing.postalCode??"";


    // if ((company.state ?? "").isNotEmpty) {
    //   await onStateChanged(company.state!);
    //   selectedState = company.state;
    // }
    //
    // if ((company.city ?? "").isNotEmpty) {
    //   selectedCity = company.city;
    //   cityController.text = company.city!;
    // }

    } catch (e) {
      debugPrint("❌ SET DATA ERROR => $e");
    }
    notifyListeners();
  }

  // Future<void> onStateChanged(String stateName) async {
  //   isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     final allStates = await getStatesOfCountry(_selectedCountryIso!);
  //     final state = allStates.firstWhere((s) => s.name == stateName);
  //     _selectedStateIso = state.isoCode;
  //     selectedState = stateName;
  //     stateController.text = stateName;
  //
  //     final List<City> cityObjects = await getStateCities(
  //       _selectedCountryIso!,
  //       _selectedStateIso!,
  //     );
  //     cities = cityObjects.map((c) => c.name).toList();
  //
  //     selectedCity = null;
  //     cityController.clear();
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error loading cities: $e");
  //   } finally {
  //     isLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> createBillingToApi(BuildContext context, {required String? cityName, required String? stateName, required String? countryName}) async {
    isLoading = true;
    notifyListeners();

    final companyId = Provider.of<CompanyViewModel>(context, listen: false).selectedCompanyId;
    if (companyId == null || companyId.isEmpty) {
      ToastService.show(context, "Please select a company first", type: ToastType.error);
      isLoading = false;
      notifyListeners();
      return;
    }

    print("📌 companyId from Provider: $companyId");
    try {
      await myRepo.createBillingToRepo(
        {
          "companyId": companyId,
          "name": nameController.text,
          "email": emailController.text,
          "phone": phoneController.text,
          "address": addressController.text,
          "gstNumber": gstNumberController.text,
          "city": cityName,
          "state": stateName,
          "postalCode": postalController.text,
          "country": countryName,
        },
        context,
      );
    } catch (e) {
      debugPrint("❌ LOGIN ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void> deleteBillingToApi(BuildContext context, {required String billingId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.deleteBillingToRepo(context, billingId: billingId);
    } catch (e) {
      debugPrint("DELETE COMPANY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

}