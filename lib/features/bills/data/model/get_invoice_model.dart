class GetInvoiceModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? timestamp;
  int? statusCode;

  GetInvoiceModel({
    this.success,
    this.data,
    this.pagination,
    this.timestamp,
    this.statusCode,
  });

  GetInvoiceModel.fromJson(Map<String, dynamic> json) {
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
  Company? company;
  Customer? customer;
  String? catalogId;
  String? invoiceNumber;
  double? subTotal;        // changed from int?
  double? taxAmount;       // changed from int?
  double? discountAmount;  // changed from int?
  double? totalAmount;     // changed from int?
  String? description;
  String? invoiceUrl;
  List<Items>? items;
  String? createdAt;

  Data({
    this.id,
    this.company,
    this.customer,
    this.catalogId,
    this.invoiceNumber,
    this.subTotal,
    this.taxAmount,
    this.discountAmount,
    this.totalAmount,
    this.description,
    this.invoiceUrl,
    this.items,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    company = json['company'] != null ? Company.fromJson(json['company']) : null;
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    catalogId = json['catalogId'];
    invoiceNumber = json['invoiceNumber'];
    subTotal = (json['subTotal'] as num?)?.toDouble();
    taxAmount = (json['taxAmount'] as num?)?.toDouble();
    discountAmount = (json['discountAmount'] as num?)?.toDouble();
    totalAmount = (json['totalAmount'] as num?)?.toDouble();
    description = json['description'];
    invoiceUrl = json['invoiceUrl'];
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
    if (company != null) {
      data['company'] = company!.toJson();
    }
    if (customer != null) {
      data['customer'] = customer!.toJson();
    }
    data['catalogId'] = catalogId;
    data['invoiceNumber'] = invoiceNumber;
    data['subTotal'] = subTotal;
    data['taxAmount'] = taxAmount;
    data['discountAmount'] = discountAmount;
    data['totalAmount'] = totalAmount;
    data['description'] = description;
    data['invoiceUrl'] = invoiceUrl;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    return data;
  }
}

class Company {
  String? id;
  String? name;
  String? templateId;
  InvoiceTemplateAssgin? invoiceTemplateAssgin;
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
  String? updatedBy;
  String? updatedAt;

  Company({
    this.id,
    this.name,
    this.templateId,
    this.invoiceTemplateAssgin,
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
    this.updatedBy,
    this.updatedAt,
  });

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    templateId = json['templateId'];
    invoiceTemplateAssgin = json['invoiceTemplateAssgin'] != null
        ? InvoiceTemplateAssgin.fromJson(json['invoiceTemplateAssgin'])
        : null;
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
    updatedBy = json['updatedBy'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['templateId'] = templateId;
    if (invoiceTemplateAssgin != null) {
      data['invoiceTemplateAssgin'] = invoiceTemplateAssgin!.toJson();
    }
    data['gstNumber'] = gstNumber;
    data['phone'] = phone;
    data['email'] = email;
    data['address'] = address;
    data['panNumber'] = panNumber;
    data['website'] = website;
    data['city'] = city;
    data['state'] = state;
    data['postalCode'] = postalCode;
    data['country'] = country;
    data['currency'] = currency;
    data['createdBy'] = createdBy;
    data['createdAt'] = createdAt;
    data['updatedBy'] = updatedBy;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class InvoiceTemplateAssgin {
  String? id;
  String? companyId;
  String? userId;
  String? sourceTemplateId;
  String? layoutType;
  String? htmlContent;
  bool? isDefault;
  String? createdAt;
  String? updatedAt;

  InvoiceTemplateAssgin({
    this.id,
    this.companyId,
    this.userId,
    this.sourceTemplateId,
    this.layoutType,
    this.htmlContent,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  InvoiceTemplateAssgin.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['companyId'];
    userId = json['userId'];
    sourceTemplateId = json['sourceTemplateId'];
    layoutType = json['layoutType'];
    htmlContent = json['htmlContent'];
    isDefault = json['isDefault'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyId'] = companyId;
    data['userId'] = userId;
    data['sourceTemplateId'] = sourceTemplateId;
    data['layoutType'] = layoutType;
    data['htmlContent'] = htmlContent;
    data['isDefault'] = isDefault;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Customer {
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

  Customer({
    this.id,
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
    this.createdAt,
  });

  Customer.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyId'] = companyId;
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    data['address'] = address;
    data['gstNumber'] = gstNumber;
    data['city'] = city;
    data['state'] = state;
    data['postalCode'] = postalCode;
    data['country'] = country;
    data['createdAt'] = createdAt;
    return data;
  }
}

class Items {
  String? id;
  String? productItemId;
  String? catalogItemId;
  String? itemName;
  String? description;
  int? quantity;           // quantity is usually integer, keep int?
  double? price;           // changed from int?
  double? taxPercent;      // changed from int?
  double? discountAmount;  // changed from int?
  double? total;           // changed from int?

  Items({
    this.id,
    this.productItemId,
    this.catalogItemId,
    this.itemName,
    this.description,
    this.quantity,
    this.price,
    this.taxPercent,
    this.discountAmount,
    this.total,
  });

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productItemId = json['productItemId'];
    catalogItemId = json['catalogItemId'];
    itemName = json['itemName'];
    description = json['description'];
    quantity = (json['quantity'] as num?)?.toInt();
    price = (json['price'] as num?)?.toDouble();
    taxPercent = (json['taxPercent'] as num?)?.toDouble();
    discountAmount = (json['discountAmount'] as num?)?.toDouble();
    total = (json['total'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productItemId'] = productItemId;
    data['catalogItemId'] = catalogItemId;
    data['itemName'] = itemName;
    data['description'] = description;
    data['quantity'] = quantity;
    data['price'] = price;
    data['taxPercent'] = taxPercent;
    data['discountAmount'] = discountAmount;
    data['total'] = total;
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