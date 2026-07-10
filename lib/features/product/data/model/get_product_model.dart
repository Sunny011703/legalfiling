class GetProductModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetProductModel(
      {this.success,
        this.data,
        this.pagination,
        this.timestamp,
        this.statusCode});

  GetProductModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    timestamp = json['timestamp'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
  String? categoryId;
  Category? category;
  String? categoryName;
  String? brandId;
  Category? brand;
  String? brandName;
  String? name;
  String? skuCode;
  String? hsnSacCode;
  String? description;
  String? unit;
  int? totalStock;  // Ye int hi rakho, parse karenge
  List<Items>? items;
  num? unitPrice;
  num? stockQuantity;
  String? createdAt;

  Data(
      {this.id,
        this.companyId,
        this.categoryId,
        this.category,
        this.categoryName,
        this.brandId,
        this.brand,
        this.brandName,
        this.name,
        this.skuCode,
        this.hsnSacCode,
        this.description,
        this.unit,
        this.totalStock,
        this.unitPrice,
        this.stockQuantity,
        this.items,
        this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    categoryId = json['categoryId'];
    category = json['category'] != null
        ? Category.fromJson(json['category'])
        : null;
    categoryName = json['categoryName'];
    brandId = json['brandId'];
    brand = json['brand'] != null ? Category.fromJson(json['brand']) : null;
    brandName = json['brandName'];
    name = json['name'];
    skuCode = json['skuCode'];
    hsnSacCode = json['hsnSacCode'];
    description = json['description'];
    unit = json['unit'];
    totalStock = json['totalStock'] is int
        ? json['totalStock']
        : (json['totalStock'] is double
        ? (json['totalStock'] as double).toInt()
        : json['totalStock']);
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
    unitPrice = json['unitPrice'];
    stockQuantity = json['stockQuantity'] ?? json['stock'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['companyId'] = this.companyId;
    data['categoryId'] = this.categoryId;
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    data['categoryName'] = this.categoryName;
    data['brandId'] = this.brandId;
    if (this.brand != null) {
      data['brand'] = this.brand!.toJson();
    }
    data['brandName'] = this.brandName;
    data['name'] = this.name;
    data['skuCode'] = this.skuCode;
    data['hsnSacCode'] = this.hsnSacCode;
    data['description'] = this.description;
    data['unit'] = this.unit;
    data['totalStock'] = this.totalStock;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['unitPrice'] = this.unitPrice;
    data['stockQuantity'] = this.stockQuantity;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class Category {
  String? id;
  String? companyId;
  String? name;
  String? description;
  String? createdAt;

  Category(
      {this.id, this.companyId, this.name, this.description, this.createdAt});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['companyId'] = this.companyId;
    data['name'] = this.name;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class Items {
  String? id;
  String? productId;
  String? itemName;
  num? unitPrice;  // int se change kar ke num kiya
  num? taxPercent;  // int se change kar ke num kiya
  num? stockQuantity;  // int se change kar ke num kiya
  String? batchNo;
  String? description;
  num? sequence;  // int se change kar ke num kiya
  bool? active;
  String? createdAt;

  Items(
      {this.id,
        this.productId,
        this.itemName,
        this.unitPrice,
        this.taxPercent,
        this.stockQuantity,
        this.batchNo,
        this.description,
        this.sequence,
        this.active,
        this.createdAt});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['productId'];
    itemName = json['itemName'];
    unitPrice = json['unitPrice'];  // Direct assign, num handles both int and double
    taxPercent = json['taxPercent'];  // Direct assign
    stockQuantity = json['stockQuantity'];  // Direct assign
    batchNo = json['batchNo'];
    description = json['description'];
    sequence = json['sequence'];  // Direct assign
    active = json['active'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['productId'] = this.productId;
    data['itemName'] = this.itemName;
    data['unitPrice'] = this.unitPrice;
    data['taxPercent'] = this.taxPercent;
    data['stockQuantity'] = this.stockQuantity;
    data['batchNo'] = this.batchNo;
    data['description'] = this.description;
    data['sequence'] = this.sequence;
    data['active'] = this.active;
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
    page = json['page'] is int
        ? json['page']
        : (json['page'] is double
        ? (json['page'] as double).toInt()
        : json['page']);
    limit = json['limit'] is int
        ? json['limit']
        : (json['limit'] is double
        ? (json['limit'] as double).toInt()
        : json['limit']);
    total = json['total'] is int
        ? json['total']
        : (json['total'] is double
        ? (json['total'] as double).toInt()
        : json['total']);
    totalPages = json['totalPages'] is int
        ? json['totalPages']
        : (json['totalPages'] is double
        ? (json['totalPages'] as double).toInt()
        : json['totalPages']);
    hasNext = json['hasNext'];
    hasPrevious = json['hasPrevious'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['totalPages'] = this.totalPages;
    data['hasNext'] = this.hasNext;
    data['hasPrevious'] = this.hasPrevious;
    return data;
  }
}