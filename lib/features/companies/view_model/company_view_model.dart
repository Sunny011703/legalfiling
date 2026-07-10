import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide State;
import 'package:country_state_city/country_state_city.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/companies/data/model/get_company_list_model.dart';
import 'package:legalfiling/features/companies/data/repository/company_repository.dart';

class CompanyViewModel extends ChangeNotifier {
  bool isLoading = false;

  final myRepo = CompanyRepository();
  GetCompanyListModel? getCompanyList;

  TextEditingController nameController = TextEditingController();
  TextEditingController templateIdController = TextEditingController();
  TextEditingController layoutTypeController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController panNumberController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  TextEditingController countryController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();

  List<String> countries = [];
  List<String> states = [];
  List<String> cities = [];

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  String? _selectedCountryIso;
  String? _selectedStateIso;

  String? selectedCompany;
  String? selectedCompanyId;





  Future<void> loadCountries() async {
    isLoading = true;
    notifyListeners();

    try {
      final List<Country> countryObjects = await getAllCountries();
      countries = countryObjects.map((c) => c.name).toList();
      notifyListeners();
    } catch (e) {
      print("Error loading countries: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> onCountryChanged(String countryName) async {
    isLoading = true;
    notifyListeners();

    try {
      final allCountries = await getAllCountries();
      final country = allCountries.firstWhere((c) => c.name == countryName);
      _selectedCountryIso = country.isoCode;
      selectedCountry = countryName;
      countryController.text = countryName;
      final List<State> stateObjects = await getStatesOfCountry(_selectedCountryIso!);
      states = stateObjects.map((s) => s.name).toList();

      selectedState = null;
      selectedCity = null;
      _selectedStateIso = null;
      stateController.clear();
      cityController.clear();
      cities.clear();
      notifyListeners();
    } catch (e) {
      print("Error loading states: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> onStateChanged(String stateName) async {
    isLoading = true;
    notifyListeners();

    try {
      final allStates = await getStatesOfCountry(_selectedCountryIso!);
      final state = allStates.firstWhere((s) => s.name == stateName);
      _selectedStateIso = state.isoCode;
      selectedState = stateName;
      stateController.text = stateName;

      final List<City> cityObjects = await getStateCities(
        _selectedCountryIso!,
        _selectedStateIso!,
      );
      cities = cityObjects.map((c) => c.name).toList();

      selectedCity = null;
      cityController.clear();
      notifyListeners();
    } catch (e) {
      print("Error loading cities: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void onCityChanged(String cityName) {
    selectedCity = cityName;
    cityController.text = cityName;
    notifyListeners();
  }

  File? logoFile;
  File? signatureFile;
  String? logoUrl;
  String? signatureUrl;


  Future<void> pickImage(BuildContext context, bool isLogo) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image, allowMultiple: false);

      if (result != null && result.files.single.path != null) {
        File originalFile = File(result.files.single.path!);
        debugPrint("Original Size: ${(await originalFile.length() / 1024).toStringAsFixed(2)} KB");

        File? compressedFile = await compressImage(originalFile);

        if (compressedFile == null) {
          ToastService.show(context, "Failed to compress image", type: ToastType.error);
          return;
        }

        debugPrint("Compressed Size: ${(await compressedFile.length() / 1024).toStringAsFixed(2)} KB");
        final sizeInKB = await compressedFile.length() / 1024;

        if (sizeInKB > 50) {
          ToastService.show(context, "Image must be less than 50 KB", type: ToastType.error);
          return;
        }
        if (isLogo) {
          logoFile = compressedFile;
        } else {
          signatureFile = compressedFile;
        }

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<File?> compressImage(File file) async {
    int quality = 80;

    while (quality >= 5) {
      final targetPath = '${file.parent.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      final result = await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
        minWidth: 480,
        minHeight: 480,
      );

      if (result == null) return null;

      final compressedFile = File(result.path);
      final sizeInKB = await compressedFile.length() / 1024;

      debugPrint(
        "Quality: $quality | Size: ${sizeInKB.toStringAsFixed(2)} KB",
      );

      if (sizeInKB <= 50) {
        return compressedFile;
      }

      quality -= 5;
    }

    return null;
  }

  Future<void> createCompanyApi(BuildContext context, {int? companyId}) async {
    isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> companyData = {
        "name": nameController.text.trim(),
        "templateId": templateIdController.text.trim(),
        "layoutType": layoutTypeController.text.trim(),
        "gstNumber": gstNumberController.text.trim(),
        "phone": phoneController.text.trim(),
        "email": emailController.text.trim(),
        "address": addressController.text.trim(),
        "panNumber": panNumberController.text.trim(),
        "website": websiteController.text.trim(),
        "city": cityController.text.trim(),
        "state": stateController.text.trim(),
        "postalCode": postalCodeController.text.trim(),
        "country": countryController.text.trim(),
        "currency": "INR",
      };

      if (companyId != null) {
        companyData["companyId"] = companyId;
      }

      final Map<String, dynamic> formData = {
        "data": jsonEncode(companyData),
      };

      final Map<String, File> files = {};

      if (logoFile != null) {
        files["logo"] = logoFile!;
      }

      if (signatureFile != null) {
        files["signature"] = signatureFile!;
      }

      await myRepo.createCompanyRepo(
        formData,
        files,
        context,
      );
    } catch (e) {
      debugPrint("CREATE COMPANY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getCompanyListApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      getCompanyList = await myRepo.getCompanyListRepo(context);
    } catch (e) {
      debugPrint("GET COMPANY LIST ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteCompanyApi(BuildContext context, {required String companyId}) async {
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.deleteCompanyRepo(context, companyId: companyId);
    } catch (e) {
      debugPrint("DELETE COMPANY ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void> setData(String companyId) async {
    final company = getCompanyList?.data?.firstWhere((e) => e.id.toString() == companyId);
    if (company == null) return;
    nameController.text = company.name ?? "";
    gstNumberController.text = company.gstNumber ?? "";
    phoneController.text = company.phone ?? "";
    emailController.text = company.email ?? "";
    addressController.text = company.address ?? "";
    panNumberController.text = company.panNumber ?? "";
    websiteController.text = company.website ?? "";
    postalCodeController.text = company.postalCode ?? "";

    if ((company.country ?? "").isNotEmpty) {
      await onCountryChanged(company.country!);
      selectedCountry = company.country;
    }

    if ((company.state ?? "").isNotEmpty) {
      await onStateChanged(company.state!);
      selectedState = company.state;
    }

    if ((company.city ?? "").isNotEmpty) {
      selectedCity = company.city;
      cityController.text = company.city!;
    }

    notifyListeners();
  }
  void clearData() {
    nameController.clear();
    gstNumberController.clear();
    phoneController.clear();
    emailController.clear();
    addressController.clear();
    panNumberController.clear();
    websiteController.clear();
    postalCodeController.clear();

    countryController.clear();
    stateController.clear();
    cityController.clear();

    selectedCountry = null;
    selectedState = null;
    selectedCity = null;

    states.clear();
    cities.clear();

    logoFile = null;
    signatureFile = null;

    notifyListeners();
  }
  void setCountry(String value) {
    countryController.text = value;
    notifyListeners();
  }

  void setState(String value) {
    stateController.text = value;
    notifyListeners();
  }

  void setCity(String value) {
    cityController.text = value;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    templateIdController.dispose();
    layoutTypeController.dispose();
    gstNumberController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    panNumberController.dispose();
    websiteController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    postalCodeController.dispose();
    super.dispose();
  }
}