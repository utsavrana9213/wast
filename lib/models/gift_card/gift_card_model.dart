class GiftCardModel {
  bool? success;
  int? status;
  String? message;
  List<GiftCards>? data;

  GiftCardModel({this.success, this.status, this.message, this.data});

  GiftCardModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GiftCards>[];
      json['data'].forEach((v) {
        data!.add(new GiftCards.fromJson(v));
      });
    }
  }


}

class GiftCards {
  String? iId;
  String? name;
  String? description;
  int? priceInCoins;
  String? currency;
  int? price;
  String? image;
  String? region;
  List<Brands>? brands;
  String? createdAt;
  String? updatedAt;
  int? iV;

  GiftCards(
      {this.iId,
        this.name,
        this.description,
        this.priceInCoins,
        this.currency,
        this.price,
        this.image,
        this.region,
        this.brands,
        this.createdAt,
        this.updatedAt,
        this.iV});

  GiftCards.fromJson(Map<String, dynamic> json) {
    iId = json['_id'];
    name = json['name'];
    description = json['description'];
    priceInCoins = json['priceInCoins'];
    currency = json['currency'];
    price = json['price'];
    image = json['image'];
    region = json['region'];
    if (json['brands'] != null) {
      brands = <Brands>[];
      json['brands'].forEach((v) {
        brands!.add( Brands.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    if (this.iId != null) {
      data['_id'] = this.iId;
    }
    data['name'] = this.name;
    data['description'] = this.description;
    data['priceInCoins'] = this.priceInCoins;
    data['currency'] = this.currency;
    data['price'] = this.price;
    data['image'] = this.image;
    data['region'] = this.region;
    if (this.brands != null) {
      data['brands'] = this.brands!.map((v) => v.toJson()).toList();
    }
    if (this.createdAt != null) {
      data['createdAt'] = this.createdAt;
    }
    if (this.updatedAt != null) {
      data['updatedAt'] = this.updatedAt;
    }
    data['__v'] = this.iV;
    return data;
  }


}

class Id {
  String? oid;

  Id({this.oid});

  Id.fromJson(Map<String, dynamic> json) {
    oid = json['$oid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['$oid'] = this.oid;
    return data;
  }
}

class Brands {
  String? brandCode;
  String? name;
  String? imageUrl;

  Brands({this.brandCode, this.name, this.imageUrl});

  Brands.fromJson(Map<String, dynamic> json) {
    brandCode = json['brand_code'];
    name = json['name'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['brand_code'] = this.brandCode;
    data['name'] = this.name;
    data['image_url'] = this.imageUrl;
    return data;
  }
}

class CreatedAt {
  String? date;

  CreatedAt({this.date});

  CreatedAt.fromJson(Map<String, dynamic> json) {
    date = json['$date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['$date'] = this.date;
    return data;
  }
}