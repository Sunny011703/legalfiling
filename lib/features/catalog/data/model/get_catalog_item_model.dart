class GetCatalogItemModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetCatalogItemModel({
    this.success,
    this.data,
    this.pagination,
    this.timestamp,
    this.statusCode,
  });

  GetCatalogItemModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    pagination =
    json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
    timestamp = json['timestamp'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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

class Data {
  String? id;
  String? companyId;
  String? name;
  String? description;
  List<Items>? items;
  String? createdAt;

  Data({
    this.id,
    this.companyId,
    this.name,
    this.description,
    this.items,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    name = json['name'];
    description = json['description'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyId'] = companyId;
    data['name'] = name;
    data['description'] = description;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    return data;
  }
}

// First Items class – catalog entry
class Items {
  String? id;
  String? productId;
  String? productItemId;
  Product? product;
  int? quantity;
  int? overridePrice;
  int? overrideTaxPercent;
  int? sequence;
  bool? active;

  Items({
    this.id,
    this.productId,
    this.productItemId,
    this.product,
    this.quantity,
    this.overridePrice,
    this.overrideTaxPercent,
    this.sequence,
    this.active,
  });

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['productId'];
    productItemId = json['productItemId'];
    product = json['product'] != null ? Product.fromJson(json['product']) : null;
    // Convert numeric values safely to int
    quantity = (json['quantity'] as num?)?.toInt();
    overridePrice = (json['overridePrice'] as num?)?.toInt();
    overrideTaxPercent = (json['overrideTaxPercent'] as num?)?.toInt();
    sequence = (json['sequence'] as num?)?.toInt();
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productId'] = productId;
    data['productItemId'] = productItemId;
    if (product != null) {
      data['product'] = product!.toJson();
    }
    data['quantity'] = quantity;
    data['overridePrice'] = overridePrice;
    data['overrideTaxPercent'] = overrideTaxPercent;
    data['sequence'] = sequence;
    data['active'] = active;
    return data;
  }
}

// Product class uses ProductItem
class Product {
  String? id;
  String? companyId;
  String? categoryId;
  Category? category;
  String? brandId;
  Category? brand;
  String? name;
  String? skuCode;
  String? hsnSacCode;
  String? description;
  String? unit;
  int? totalStock;
  List<ProductItem>? items;
  String? createdAt;

  Product({
    this.id,
    this.companyId,
    this.categoryId,
    this.category,
    this.brandId,
    this.brand,
    this.name,
    this.skuCode,
    this.hsnSacCode,
    this.description,
    this.unit,
    this.totalStock,
    this.items,
    this.createdAt,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    categoryId = json['categoryId'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    brandId = json['brandId'];
    brand = json['brand'] != null ? Category.fromJson(json['brand']) : null;
    name = json['name'];
    skuCode = json['skuCode'];
    hsnSacCode = json['hsnSacCode'];
    description = json['description'];
    unit = json['unit'];
    totalStock = (json['totalStock'] as num?)?.toInt();
    if (json['items'] != null) {
      items = <ProductItem>[];
      json['items'].forEach((v) {
        items!.add(ProductItem.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyId'] = companyId;
    data['categoryId'] = categoryId;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    data['brandId'] = brandId;
    if (brand != null) {
      data['brand'] = brand!.toJson();
    }
    data['name'] = name;
    data['skuCode'] = skuCode;
    data['hsnSacCode'] = hsnSacCode;
    data['description'] = description;
    data['unit'] = unit;
    data['totalStock'] = totalStock;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    return data;
  }
}

class Category {
  String? id;
  String? companyId;
  String? name;
  String? description;
  String? createdAt;

  Category({
    this.id,
    this.companyId,
    this.name,
    this.description,
    this.createdAt,
  });

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyId'] = companyId;
    data['name'] = name;
    data['description'] = description;
    data['createdAt'] = createdAt;
    return data;
  }
}

// ProductItem (renamed second Items)
class ProductItem {
  String? id;
  String? productId;
  String? itemName;
  int? unitPrice;
  int? taxPercent;
  int? stockQuantity;
  String? batchNo;
  String? description;
  int? sequence;
  bool? active;
  String? createdAt;

  ProductItem({
    this.id,
    this.productId,
    this.itemName,
    this.unitPrice,
    this.taxPercent,
    this.stockQuantity,
    this.batchNo,
    this.description,
    this.sequence,
    this.active,
    this.createdAt,
  });

  ProductItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['productId'];
    itemName = json['itemName'];
    unitPrice = (json['unitPrice'] as num?)?.toInt();
    taxPercent = (json['taxPercent'] as num?)?.toInt();
    stockQuantity = (json['stockQuantity'] as num?)?.toInt();
    batchNo = json['batchNo'];
    description = json['description'];
    sequence = (json['sequence'] as num?)?.toInt();
    active = json['active'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productId'] = productId;
    data['itemName'] = itemName;
    data['unitPrice'] = unitPrice;
    data['taxPercent'] = taxPercent;
    data['stockQuantity'] = stockQuantity;
    data['batchNo'] = batchNo;
    data['description'] = description;
    data['sequence'] = sequence;
    data['active'] = active;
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
    this.hasPrevious,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    page = (json['page'] as num?)?.toInt();
    limit = (json['limit'] as num?)?.toInt();
    total = (json['total'] as num?)?.toInt();
    totalPages = (json['totalPages'] as num?)?.toInt();
    hasNext = json['hasNext'];
    hasPrevious = json['hasPrevious'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['limit'] = limit;
    data['total'] = total;
    data['totalPages'] = totalPages;
    data['hasNext'] = hasNext;
    data['hasPrevious'] = hasPrevious;
    return data;
  }
}