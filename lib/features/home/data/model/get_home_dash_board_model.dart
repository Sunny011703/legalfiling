class GetDashBoardModel {
  bool? success;
  String? message;
  Data? data;
  String? timestamp;
  int? statusCode;

  GetDashBoardModel({
    this.success,
    this.message,
    this.data,
    this.timestamp,
    this.statusCode,
  });

  GetDashBoardModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['timestamp'] = timestamp;
    data['statusCode'] = statusCode;
    return data;
  }
}

class Data {
  double? totalCompanies;
  double? totalBills;
  double? totalBrands;
  double? totalCategories;
  double? totalProducts;
  double? totalCustomers;
  double? totalCatalogs;
  double? totalRevenue;
  double? totalTax;
  double? totalDiscount;
  List<CompanySummaries>? companySummaries;

  Data({
    this.totalCompanies,
    this.totalBills,
    this.totalBrands,
    this.totalCategories,
    this.totalProducts,
    this.totalCustomers,
    this.totalCatalogs,
    this.totalRevenue,
    this.totalTax,
    this.totalDiscount,
    this.companySummaries,
  });

  Data.fromJson(Map<String, dynamic> json) {
    totalCompanies = _toDouble(json['totalCompanies']);
    totalBills = _toDouble(json['totalBills']);
    totalBrands = _toDouble(json['totalBrands']);
    totalCategories = _toDouble(json['totalCategories']);
    totalProducts = _toDouble(json['totalProducts']);
    totalCustomers = _toDouble(json['totalCustomers']);
    totalCatalogs = _toDouble(json['totalCatalogs']);
    totalRevenue = _toDouble(json['totalRevenue']);
    totalTax = _toDouble(json['totalTax']);
    totalDiscount = _toDouble(json['totalDiscount']);
    if (json['companySummaries'] != null) {
      companySummaries = <CompanySummaries>[];
      json['companySummaries'].forEach((v) {
        companySummaries!.add(CompanySummaries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalCompanies'] = totalCompanies;
    data['totalBills'] = totalBills;
    data['totalBrands'] = totalBrands;
    data['totalCategories'] = totalCategories;
    data['totalProducts'] = totalProducts;
    data['totalCustomers'] = totalCustomers;
    data['totalCatalogs'] = totalCatalogs;
    data['totalRevenue'] = totalRevenue;
    data['totalTax'] = totalTax;
    data['totalDiscount'] = totalDiscount;
    if (companySummaries != null) {
      data['companySummaries'] = companySummaries!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  // Helper to safely convert any numeric value to double
  double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble(); // fallback
    return null;
  }
}

class CompanySummaries {
  String? companyId;
  String? companyName;
  double? bills;
  double? brands;
  double? categories;
  double? products;
  double? customers;
  double? catalogs;
  double? revenue;

  CompanySummaries({
    this.companyId,
    this.companyName,
    this.bills,
    this.brands,
    this.categories,
    this.products,
    this.customers,
    this.catalogs,
    this.revenue,
  });

  CompanySummaries.fromJson(Map<String, dynamic> json) {
    companyId = json['companyId'];
    companyName = json['companyName'];
    bills = _toDouble(json['bills']);
    brands = _toDouble(json['brands']);
    categories = _toDouble(json['categories']);
    products = _toDouble(json['products']);
    customers = _toDouble(json['customers']);
    catalogs = _toDouble(json['catalogs']);
    revenue = _toDouble(json['revenue']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyId'] = companyId;
    data['companyName'] = companyName;
    data['bills'] = bills;
    data['brands'] = brands;
    data['categories'] = categories;
    data['products'] = products;
    data['customers'] = customers;
    data['catalogs'] = catalogs;
    data['revenue'] = revenue;
    return data;
  }

  // Helper to safely convert any numeric value to double
  double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();
    return null;
  }
}