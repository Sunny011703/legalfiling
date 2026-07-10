class GetBillingModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetBillingModel(
      {this.success,
        this.data,
        this.pagination,
        this.timestamp,
        this.statusCode});

  GetBillingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
    timestamp = json['timestamp'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    data['timestamp'] = this.timestamp;
    data['statusCode'] = this.statusCode;
    return data;
  }
}

class Data {
  String? id;
  String? companyId;
  String? name;
  String? email;
  String? phone;
  String? address;
  String? gstNumber;
  String? city;
  String? state;
  String? postalCode;
  String? country;
  String? createdAt;

  Data(
      {this.id,
        this.companyId,
        this.name,
        this.email,
        this.phone,
        this.address,
        this.gstNumber,
        this.city,
        this.state,
        this.postalCode,
        this.country,
        this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    address = json['address'];
    gstNumber = json['gstNumber'];
    city = json['city'];
    state = json['state'];
    postalCode = json['postalCode'];
    country = json['country'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['companyId'] = this.companyId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['gstNumber'] = this.gstNumber;
    data['city'] = this.city;
    data['state'] = this.state;
    data['postalCode'] = this.postalCode;
    data['country'] = this.country;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class Pagination {
  int? page;
  int? limit;
  int? total;
  int? totalPages;
  bool? hasNext;
  bool? hasPrevious;

  Pagination(
      {this.page,
        this.limit,
        this.total,
        this.totalPages,
        this.hasNext,
        this.hasPrevious});

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    totalPages = json['totalPages'];
    hasNext = json['hasNext'];
    hasPrevious = json['hasPrevious'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['totalPages'] = this.totalPages;
    data['hasNext'] = this.hasNext;
    data['hasPrevious'] = this.hasPrevious;
    return data;
  }
}
