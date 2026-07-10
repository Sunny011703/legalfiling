class GetCompanyListModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetCompanyListModel(
      {this.success,
        this.data,
        this.pagination,
        this.timestamp,
        this.statusCode});

  GetCompanyListModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? gstNumber;
  String? phone;
  String? email;
  String? address;
  String? panNumber;
  String? website;
  String? city;
  String? state;
  String? postalCode;
  String? country;
  String? currency;
  String? createdBy;
  String? createdAt;
  String? updatedAt;
  String? logoUrl;

  Data(
      {this.id,
        this.name,
        this.gstNumber,
        this.phone,
        this.email,
        this.address,
        this.panNumber,
        this.website,
        this.city,
        this.state,
        this.postalCode,
        this.country,
        this.currency,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.logoUrl});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gstNumber = json['gstNumber'];
    phone = json['phone'];
    email = json['email'];
    address = json['address'];
    panNumber = json['panNumber'];
    website = json['website'];
    city = json['city'];
    state = json['state'];
    postalCode = json['postalCode'];
    country = json['country'];
    currency = json['currency'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    logoUrl = json['logoUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['gstNumber'] = this.gstNumber;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['address'] = this.address;
    data['panNumber'] = this.panNumber;
    data['website'] = this.website;
    data['city'] = this.city;
    data['state'] = this.state;
    data['postalCode'] = this.postalCode;
    data['country'] = this.country;
    data['currency'] = this.currency;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['logoUrl'] = this.logoUrl;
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
