class StoreListingModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  StoreListingModel({this.success, this.status, this.message, this.data});

  StoreListingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? totalItems;
  Offer? offer;
  Offer? voucher;

  Data({this.totalItems, this.offer, this.voucher});

  Data.fromJson(Map<String, dynamic> json) {
    totalItems = json['totalItems'];
    offer = json['offer'] != null ? Offer.fromJson(json['offer']) : null;
    voucher = json['voucher'] != null ? Offer.fromJson(json['voucher']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['totalItems'] = this.totalItems;
    if (this.offer != null) data['offer'] = this.offer!.toJson();
    if (this.voucher != null) data['voucher'] = this.voucher!.toJson();
    return data;
  }
}

class Offer {
  int? totalItems;
  int? totalPages;
  int? currentPage;
  List<Items>? items;

  Offer({this.totalItems, this.totalPages, this.currentPage, this.items});

  Offer.fromJson(Map<String, dynamic> json) {
    totalItems = json['totalItems'];
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['totalItems'] = this.totalItems;
    data['totalPages'] = this.totalPages;
    data['currentPage'] = this.currentPage;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? sId;
  String? name;
  String? description;
  String? image;
  String? type;
  int? discountPercentage;
  String? expiryDate; // or DateTime? if parsed
  String? discountOnProduct;
  double? discountAmount;
  int? priceInCoins;
  String? regionName;
  List<Brand>? brandList;

  Items({
    this.sId,
    this.name,
    this.description,
    this.image,
    this.type,
    this.discountPercentage,
    this.expiryDate,
    this.discountOnProduct,
    this.discountAmount,
    this.priceInCoins,
    this.regionName,
    this.brandList,
  });

  Items.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    type = json['type'];
    discountPercentage = json['discountPercentage'];
    expiryDate = json['expiryDate'];
    discountOnProduct = json['discountOnProduct'];
    discountAmount = (json['discountAmmount'] is int)
        ? (json['discountAmmount'] as int).toDouble()
        : json['discountAmmount'];
    priceInCoins = json['priceInCoins'];
    regionName = json['regionName'];
    if (json['brandList'] != null) {
      brandList = <Brand>[];
      json['brandList'].forEach((v) {
        brandList!.add(Brand.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image'] = this.image;
    data['type'] = this.type;
    data['discountPercentage'] = this.discountPercentage;
    data['expiryDate'] = this.expiryDate;
    data['discountOnProduct'] = this.discountOnProduct;
    data['discountAmmount'] = this.discountAmount;
    data['priceInCoins'] = this.priceInCoins;
    data['regionName'] = this.regionName;
    if (this.brandList != null) {
      data['brandList'] = this.brandList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Brand {
  String? label;
  String? value;
  String? id;

  Brand({this.label, this.value, this.id});

  Brand.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    value = json['value'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['label'] = this.label;
    data['value'] = this.value;
    data['_id'] = this.id;
    return data;
  }
}



// class StoreListingModel {
//   bool? success;
//   int? status;
//   String? message;
//   Data? data;
//
//   StoreListingModel({this.success, this.status, this.message, this.data});
//
//   StoreListingModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   int? totalItems;
//   Offer? offer;
//   Offer? voucher;
//
//   Data({this.totalItems, this.offer, this.voucher});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     totalItems = json['totalItems'];
//     offer = json['offer'] != null ? new Offer.fromJson(json['offer']) : null;
//     voucher =
//     json['voucher'] != null ? new Offer.fromJson(json['voucher']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['totalItems'] = this.totalItems;
//     if (this.offer != null) {
//       data['offer'] = this.offer!.toJson();
//     }
//     if (this.voucher != null) {
//       data['voucher'] = this.voucher!.toJson();
//     }
//     return data;
//   }
// }
//
// class Offer {
//   int? totalItems;
//   int? totalPages;
//   int? currentPage;
//   List<Items>? items;
//
//   Offer({this.totalItems, this.totalPages, this.currentPage, this.items});
//
//   Offer.fromJson(Map<String, dynamic> json) {
//     totalItems = json['totalItems'];
//     totalPages = json['totalPages'];
//     currentPage = json['currentPage'];
//     if (json['items'] != null) {
//       items = <Items>[];
//       json['items'].forEach((v) {
//         items!.add(new Items.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['totalItems'] = this.totalItems;
//     data['totalPages'] = this.totalPages;
//     data['currentPage'] = this.currentPage;
//     if (this.items != null) {
//       data['items'] = this.items!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Items {
//   String? sId;
//   String? name;
//   String? description;
//   String? image;
//   String? type;
//   int? discountPercentage;
//   dynamic expiryDate;
//   String? discountOnProduct;
//   int? discountAmmount;
//   int? priceInCoins;
//   dynamic brandName;
//
//   Items(
//       {this.sId,
//         this.name,
//         this.description,
//         this.image,
//         this.type,
//         this.discountPercentage,
//         this.expiryDate,
//         this.discountOnProduct,
//         this.discountAmmount,
//         this.priceInCoins,
//         this.brandName,
//       });
//
//   Items.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     description = json['description'];
//     image = json['image'];
//     type = json['type'];
//     discountPercentage = json['discountPercentage'];
//     expiryDate = json['expiryDate'];
//     discountOnProduct = json['discountOnProduct'];
//     discountAmmount = json['discountAmmount'];
//     priceInCoins = json['priceInCoins'];
//     // brandName = json['brandName'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['name'] = this.name;
//     data['description'] = this.description;
//     data['image'] = this.image;
//     data['type'] = this.type;
//     data['discountPercentage'] = this.discountPercentage;
//     data['expiryDate'] = this.expiryDate;
//     data['discountOnProduct'] = this.discountOnProduct;
//     data['discountAmmount'] = this.discountAmmount;
//     data['priceInCoins'] = this.priceInCoins;
//     return data;
//   }
// }
