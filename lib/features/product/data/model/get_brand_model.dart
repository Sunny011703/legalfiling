class GetBrandModel {
  bool? success;
  List<BrandData>? data; // 🔥 Data ki jagah BrandData
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetBrandModel({
    this.success,
    this.data,
    this.pagination,
    this.timestamp,
    this.statusCode
  });

  GetBrandModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <BrandData>[];
      json['data'].forEach((v) {
        data!.add(BrandData.fromJson(v)); // 🔥 Data ki jagah BrandData
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    timestamp = json['timestamp'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    data['timestamp'] = timestamp;
    data['statusCode'] = statusCode;
    return data;
  }
}

class BrandData { // 🔥 Data ki jagah BrandData
  String? id;
  String? companyId;
  String? name;
  String? description;
  String? createdAt;

  BrandData({
    this.id,
    this.companyId,
    this.name,
    this.description,
    this.createdAt
  });

  BrandData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['companyId'] = companyId;
    data['name'] = name;
    data['description'] = description;
    data['createdAt'] = createdAt;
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

  Pagination({
    this.page,
    this.limit,
    this.total,
    this.totalPages,
    this.hasNext,
    this.hasPrevious
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    totalPages = json['totalPages'];
    hasNext = json['hasNext'];
    hasPrevious = json['hasPrevious'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['page'] = page;
    data['limit'] = limit;
    data['total'] = total;
    data['totalPages'] = totalPages;
    data['hasNext'] = hasNext;
    data['hasPrevious'] = hasPrevious;
    return data;
  }
}