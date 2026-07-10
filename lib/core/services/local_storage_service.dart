import 'package:hive/hive.dart';

class LocalStorageService {
  static final _box = Hive.box('appBox');

  /// ------------------ Company Color ------------------
  static Future<void> saveCompanyColor(String color) async {
    await _box.put('companyColor', color);
  }

  static String getCompanyColor() {
    return _box.get('companyColor') ?? "";
  }

  /// ------------------ Employee ID ------------------
  static Future<void> saveEmployeeId(int empId) async {
    await _box.put('empId', empId);
  }

  static int getEmployeeId() {
    return _box.get('empId') ?? 0;
  }


  static Future<void>saveDepartmentId(int departmentId)async{
    await _box.put('departmentId', departmentId);
  }

  static int getDepartmentId(){
    return _box.get('departmentId')??0;
  }

  static Future<void>saveDesignation(int designationId)async{
    await _box.put("designationId", designationId);
  }

  static int getDesignation(){
    return _box.get('designationId')??0;
  }

  static Future<void>saveWorkLocationId(int workLocationId)async{
    await _box.put("workLocationId", workLocationId);
  }

  static int getWorkLocationId(){
    return _box.get('workLocationId')??0;
  }

  static Future<void>saveRoleId(int roleId)async{
    await _box.put('roleId', roleId);
  }

  static int getRoleId(){
    return _box.get('roleId')??0;
  }

  static Future<void>saveCompanyId(int companyId)async{
    await _box.put('companyId', companyId);
  }

  static int getCompanyId() {
    return _box.get('companyId') ?? 0;
  }

  static Future<void>saveResetId(int resetId)async{
    await _box.put("resetId", resetId);
  }
  static int getResetId(){
    return _box.get('resetId');
  }

  static Future<void>saveOnboardingStatus(String onboardingStatus)async{
    await _box.put('onboardingStatus', onboardingStatus);
  }
  static String getOnboardingStatus(){
    return _box.get("onboardingStatus")??"";
  }

  static Future<void>saveRoleName(String roleName)async{
    return _box.put("roleName", roleName);
  }
  static String getRoleName(){
    return _box.get('roleName')??"";
  }
  /// ------------------ Company Name ------------------
  static Future<void> saveCompanyName(String companyName) async {
    await _box.put('companyName', companyName);
  }

  static String getCompanyName() {
    return _box.get('companyName') ?? "";
  }

  /// ✅ ------------------ Company Logo ------------------
  static Future<void> saveCompanyLogo(String logo) async {
    await _box.put('companyLogo', logo);
  }

  static String getCompanyLogo() {
    return _box.get('companyLogo') ?? "";
  }

  /// ------------------ Clear ------------------
  static Future<void> clearAll() async {
    await _box.clear();
  }
}