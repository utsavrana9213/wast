class RedeemGiftCardModel{
   bool? success;
   int? status;
   String? message;
   RedeemGiftCard? data;

  RedeemGiftCardModel({ this.success,  this.status,  this.message, this.data});

  RedeemGiftCardModel.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    status =  json["status"];
    message = json["message"];
    data = json["data"] != null ? RedeemGiftCard.fromJson(json["data"]) : null;
  }
}

class RedeemGiftCard {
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
  int? discountAmmount;
  // List<Null>? discountOnBrands;
  int? priceInCoins;
  String? status;
  String? issuedAt;
  String? claimedAt;
  bool? isDeleted;
  String? sId;
  int? iV;

  RedeemGiftCard(
      {this.itemId,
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
        this.sId,
        this.iV});

  RedeemGiftCard.fromJson(Map<String, dynamic> json) {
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
    sId = json['_id'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
    data['_id'] = this.sId;
    data['__v'] = this.iV;
    return data;
  }
}