import 'package:flutter/cupertino.dart';
import 'package:legalfiling/core/utils/toast_service.dart';
import 'package:legalfiling/features/auth/data/repository/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository myRepo = AuthRepository();

  bool isLoading = false;

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();

  Future<void> registerApi(BuildContext context) async {
    if (firstNameController.text.isEmpty) {
      ToastService.show(context, "Enter  the first name",
          type: ToastType.error);
      return;
    }
    if (lastNameController.text.isEmpty) {
      ToastService.show(context, "Enter  the last name", type: ToastType.error);
      return;
    }
    if (mobileNoController.text.isEmpty) {
      ToastService.show(context, "Enter  the mobile no.", type: ToastType.error);
      return;
    }
    if (emailController.text.isEmpty) {
      ToastService.show(context, "Enter  the email Id", type: ToastType.error);
      return;
    }
    if (passwordController.text.isEmpty) {
      ToastService.show(context, "Enter  the password", type: ToastType.error);
      return;
    }
    isLoading = true;
    notifyListeners();

    try {
      final response = await myRepo.registerRepo({
        "first_name": firstNameController.text.trim(),
        "last_name": lastNameController.text.trim(),
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
        "mobileNo": mobileNoController.text.trim(),
      }, context);

      debugPrint("✅ REGISTER RESPONSE => $response");
      if (response != null) {
        debugPrint("User Registered Successfully");
      }
    } catch (e) {
      debugPrint("❌ REGISTER ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginApi(BuildContext context) async {

    if (emailController.text.isEmpty) {
      ToastService.show(context, "Enter  the email Id", type: ToastType.error);
      return;
    }
    if (passwordController.text.isEmpty) {
      ToastService.show(context, "Enter  the password", type: ToastType.error);
      return;
    }
    isLoading = true;
    notifyListeners();
    try {
      await myRepo.loginRepo({
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
      }, context);
    } catch (e) {
      debugPrint("❌ LOGIN ERROR => $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshTokenApi() async {
    isLoading = true;
    notifyListeners();

    try {
      await myRepo.refreshTokenRepo();
      // Optionally show success message
      // ToastService.show(context, "Token refreshed successfully", type: ToastType.success);
    } catch (e) {
      // Handle error - maybe navigate to login
      // ToastService.show(context, e.toString(), type: ToastType.error);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    mobileNoController.dispose();
    super.dispose();
  }
}
