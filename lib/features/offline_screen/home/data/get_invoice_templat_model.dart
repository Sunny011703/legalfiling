class GetInvoiceTemplateModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetInvoiceTemplateModel(
      {this.success,
        this.data,
        this.pagination,
        this.timestamp,
        this.statusCode});

  GetInvoiceTemplateModel.fromJson(Map<String, dynamic> json) {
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
  String? layoutType;
  String? categoryType;
  String? htmlContent;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.name,
        this.layoutType,
        this.categoryType,
        this.htmlContent,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? json['_id'];
    name = json['name'] ?? json['templateName'] ?? json['title'];
    layoutType = json['layoutType'] ?? json['layout_type'] ?? json['type'];
    categoryType = json['categoryType'] ?? json['category_type'] ?? json['category'];
    htmlContent = json['htmlContent'] ?? json['html_content'] ?? json['html'] ?? json['content'] ?? json['template'];
    createdAt = json['createdAt'] ?? json['created_at'];
    updatedAt = json['updatedAt'] ?? json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['layoutType'] = this.layoutType;
    data['categoryType'] = this.categoryType;
    data['htmlContent'] = this.htmlContent;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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
    page = json['page'] is num ? (json['page'] as num).toInt() : json['page'];
    limit = json['limit'] is num ? (json['limit'] as num).toInt() : json['limit'];
    total = json['total'] is num ? (json['total'] as num).toInt() : json['total'];
    totalPages = json['totalPages'] is num ? (json['totalPages'] as num).toInt() : json['totalPages'];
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
