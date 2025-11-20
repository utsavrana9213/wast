class UserTransectionModel {
  bool? success;
  int? status;
  String? message;
  List<UserTransectionData>? data;

  UserTransectionModel({this.success, this.status, this.message, this.data});

  UserTransectionModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <UserTransectionData>[];
      json['data'].forEach((v) {
        data!.add(new UserTransectionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserTransectionData {
  String? sId;
  String? itemId;
  String? userId;
  String? name;
  String? description;
  String? image;
  String? type;
  dynamic discountPercentage;
  dynamic expiryDate;
  String? discountOnProduct;
  String? voucherLink;
  String? discountOnRegions;
  dynamic discountAmmount;
  // List<Null>? discountOnBrands;
  int? priceInCoins;
  String? status;
  String? issuedAt;
  dynamic claimedAt;
  bool? isDeleted;
  int? iV;

  UserTransectionData(
      {this.sId,
        this.itemId,
        this.userId,
        this.name,
        this.description,
        this.image,
        this.type,
        this.discountPercentage,
        this.expiryDate,
        this.discountOnProduct,
        this.voucherLink,
        this.discountOnRegions,
        this.discountAmmount,
        // this.discountOnBrands,
        this.priceInCoins,
        this.status,
        this.issuedAt,
        this.claimedAt,
        this.isDeleted,
        this.iV});

  UserTransectionData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    itemId = json['itemId'];
    userId = json['userId'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    type = json['type'];
    discountPercentage = json['discountPercentage'];
    expiryDate = json['expiryDate'];
    discountOnProduct = json['discountOnProduct'];
    voucherLink = json['voucherLink'];
    discountOnRegions = json['discountOnRegions'];
    discountAmmount = json['discountAmmount'];
    // if (json['discountOnBrands'] != null) {
    //   discountOnBrands = <Null>[];
    //   json['discountOnBrands'].forEach((v) {
    //     discountOnBrands!.add(new Null.fromJson(v));
    //   });
    // }
    priceInCoins = json['priceInCoins'];
    status = json['status'];
    issuedAt = json['issuedAt'];
    claimedAt = json['claimedAt'];
    isDeleted = json['isDeleted'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['itemId'] = this.itemId;
    data['userId'] = this.userId;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image'] = this.image;
    data['type'] = this.type;
    data['discountPercentage'] = this.discountPercentage;
    data['expiryDate'] = this.expiryDate;
    data['discountOnProduct'] = this.discountOnProduct;
    data['voucherLink'] = this.voucherLink;
    data['discountOnRegions'] = this.discountOnRegions;
    data['discountAmmount'] = this.discountAmmount;
    // if (this.discountOnBrands != null) {
    //   data['discountOnBrands'] =
    //       this.discountOnBrands!.map((v) => v.toJson()).toList();
    // }
    data['priceInCoins'] = this.priceInCoins;
    data['status'] = this.status;
    data['issuedAt'] = this.issuedAt;
    data['claimedAt'] = this.claimedAt;
    data['isDeleted'] = this.isDeleted;
    data['__v'] = this.iV;
    return data;
  }
}




//
// class UserTransectionModel {
//   bool? success;
//   int? status;
//   String? message;
//   List<UserTransectionData>? data;
//
//   UserTransectionModel({this.success, this.status, this.message, this.data});
//
//   UserTransectionModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <UserTransectionData>[];
//       json['data'].forEach((v) {
//         data!.add(UserTransectionData.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['success'] = success;
//     data['status'] = status;
//     data['message'] = message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class UserTransectionData {
//   String? sId;
//   String? itemId;
//   String? userId;
//   String? name;
//   String? description;
//   String? image;
//   String? type;
//   int? discountPercentage;
//   dynamic expiryDate;
//   String? discountOnProduct;
//   String? voucherLink;
//   String? discountOnRegions;
//   int? discountAmmount;
//   List<dynamic>? discountOnBrands;
//   int? priceInCoins;
//   String? status;
//   String? issuedAt;
//   dynamic claimedAt;
//   bool? isDeleted;
//   int? iV;
//
//   UserTransectionData(
//       {this.sId,
//         this.itemId,
//         this.userId,
//         this.name,
//         this.description,
//         this.image,
//         this.type,
//         this.discountPercentage,
//         this.expiryDate,
//         this.discountOnProduct,
//         this.voucherLink,
//         this.discountOnRegions,
//         this.discountAmmount,
//         this.discountOnBrands,
//         this.priceInCoins,
//         this.status,
//         this.issuedAt,
//         this.claimedAt,
//         this.isDeleted,
//         this.iV});
//
//   UserTransectionData.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     itemId = json['itemId'];
//     userId = json['userId'];
//     name = json['name'];
//     description = json['description'];
//     image = json['image'];
//     type = json['type'];
//     discountPercentage = json['discountPercentage'];
//     expiryDate = json['expiryDate'];
//     discountOnProduct = json['discountOnProduct'];
//     voucherLink = json['voucherLink'];
//     discountOnRegions = json['discountOnRegions'];
//     discountAmmount = json['discountAmmount'];
//     // if (json['discountOnBrands'] != null) {
//     //   discountOnBrands = <Null>[];
//     //   json['discountOnBrands'].forEach((v) {
//     //     discountOnBrands!.add(new .fromJson(v));
//     //   });
//     // }
//     priceInCoins = json['priceInCoins'];
//     status = json['status'];
//     issuedAt = json['issuedAt'];
//     claimedAt = json['claimedAt'];
//     isDeleted = json['isDeleted'];
//     iV = json['__v'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['_id'] = sId;
//     data['itemId'] = itemId;
//     data['userId'] = userId;
//     data['name'] = name;
//     data['description'] = description;
//     data['image'] = image;
//     data['type'] = type;
//     data['discountPercentage'] = discountPercentage;
//     data['expiryDate'] = expiryDate;
//     data['discountOnProduct'] = discountOnProduct;
//     data['voucherLink'] = voucherLink;
//     data['discountOnRegions'] = discountOnRegions;
//     data['discountAmmount'] = discountAmmount;
//     // if (this.discountOnBrands != null) {
//     //   data['discountOnBrands'] =
//     //       this.discountOnBrands!.map((v) => v.toJson()).toList();
//     // }
//     data['priceInCoins'] = priceInCoins;
//     data['status'] = status;
//     data['issuedAt'] = issuedAt;
//     data['claimedAt'] = claimedAt;
//     data['isDeleted'] = isDeleted;
//     data['__v'] = iV;
//     return data;
//   }
// }
