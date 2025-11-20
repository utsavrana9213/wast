class DistributedBadgeModel {
  bool? success;
  int? status;
  String? message;
  List<DistributedData>? data;

  DistributedBadgeModel({this.success, this.status, this.message, this.data});

  DistributedBadgeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DistributedData>[];
      json['data'].forEach((v) {
        data!.add(DistributedData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DistributedData {
  dynamic sId;
  dynamic userId;
  dynamic rewardId;
  dynamic name;
  dynamic badgeId;
  dynamic badgeTitle;
  dynamic badgeImage;
  dynamic coins;
  dynamic type;
  dynamic voucherLink;
  dynamic discountAmmount;
  List<String>? discountBrands;
  dynamic discountexpieryDate;
  dynamic status;
  dynamic createdAt;
  dynamic updatedAt;
  int? iV;

  DistributedData(
      {this.sId,
        this.userId,
        this.rewardId,
        this.name,
        this.badgeId,
        this.badgeTitle,
        this.badgeImage,
        this.coins,
        this.type,
        this.voucherLink,
        this.discountAmmount,
        this.discountBrands,
        this.discountexpieryDate,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.iV});

  DistributedData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    rewardId = json['rewardId'];
    name = json['name'];
    badgeId = json['badgeId'];
    badgeTitle = json['badgeTitle'];
    badgeImage = json['badgeImage'];
    coins = json['coins'];
    type = json['type'];
    voucherLink = json['voucherLink'];
    discountAmmount = json['discountAmmount'];
    discountBrands = json['discountBrands'].cast<String>();
    discountexpieryDate = json['discountexpieryDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['rewardId'] = rewardId;
    data['name'] = name;
    data['badgeId'] = badgeId;
    data['badgeTitle'] = badgeTitle;
    data['badgeImage'] = badgeImage;
    data['coins'] = coins;
    data['type'] = type;
    data['voucherLink'] = voucherLink;
    data['discountAmmount'] = discountAmmount;
    data['discountBrands'] = discountBrands;
    data['discountexpieryDate'] = discountexpieryDate;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
