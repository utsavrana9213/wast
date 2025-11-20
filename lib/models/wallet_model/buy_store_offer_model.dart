class BuyStoreOfferModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  BuyStoreOfferModel({this.success, this.status, this.message, this.data});

  BuyStoreOfferModel.fromJson(Map<String, dynamic> json) {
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
  String? itemId;
  String? userId;
  String? name;
  String? description;
  String? image;
  String? type;
  int? discountPercentage;
  String? expiryDate;
  String? discountOnProduct;
  String? voucherLink;
  String? discountOnRegions;
  double? discountAmount; // Corrected spelling and type
  List<dynamic>? discountOnBrands;
  int? priceInCoins;
  String? status;
  String? issuedAt;
  dynamic claimedAt;
  bool? isDeleted;
  String? sId;
  int? iV;

  Data({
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
    this.discountAmount,
    this.discountOnBrands,
    this.priceInCoins,
    this.status,
    this.issuedAt,
    this.claimedAt,
    this.isDeleted,
    this.sId,
    this.iV,
  });

  Data.fromJson(Map<String, dynamic> json) {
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
    discountAmount = (json['discountAmmount'] is int)
        ? (json['discountAmmount'] as int).toDouble()
        : json['discountAmmount'];
    discountOnBrands = json['discountOnBrands'];
    priceInCoins = json['priceInCoins'];
    status = json['status'];
    issuedAt = json['issuedAt'];
    claimedAt = json['claimedAt'];
    isDeleted = json['isDeleted'];
    sId = json['_id'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
    data['discountAmmount'] = this.discountAmount;
    data['discountOnBrands'] = this.discountOnBrands;
    data['priceInCoins'] = this.priceInCoins;
    data['status'] = this.status;
    data['issuedAt'] = this.issuedAt;
    data['claimedAt'] = this.claimedAt;
    data['isDeleted'] = this.isDeleted;
    data['_id'] = this.sId;
    data['__v'] = this.iV;
    return data;
  }
}

