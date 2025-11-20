class CollectCoinsModel {
  final bool? success;
  final int? status;
  final dynamic message;
  final CollectCoinsData? data;

  CollectCoinsModel({
    this.success,
    this.status,
    this.message,
    this.data,
  });

  factory CollectCoinsModel.fromJson(Map<String, dynamic> json) {
    return CollectCoinsModel(
      success: json['success'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? CollectCoinsData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class CollectCoinsData {
  final dynamic id;
  final dynamic challengeId;
  final dynamic userId;
  final dynamic coins;
  final dynamic completedCriteria;
  final dynamic discountOnProduct;
  final dynamic discountPercentage;
  final dynamic voucherLink;
  final dynamic badgeTitle;
  final dynamic badgeImage;
  final dynamic status;
  final dynamic claimedAt;
  final dynamic issuedAt;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic v;

  CollectCoinsData({
    this.id,
    this.challengeId,
    this.userId,
    this.coins,
    this.completedCriteria,
    this.discountOnProduct,
    this.discountPercentage,
    this.voucherLink,
    this.badgeTitle,
    this.badgeImage,
    this.status,
    this.claimedAt,
    this.issuedAt,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CollectCoinsData.fromJson(Map<String, dynamic> json) {
    return CollectCoinsData(
      id: json['_id'],
      challengeId: json['challengeId'],
      userId: json['userId'],
      coins: json['coins'],
      completedCriteria: json['completedCriteria'],
      discountOnProduct: json['discountOnProduct'],
      discountPercentage: json['discountPercentage'],
      voucherLink: json['voucherLink'],
      badgeTitle: json['badgeTitle'],
      badgeImage: json['badgeImage'],
      status: json['status'],
      claimedAt: json['claimedAt'],
      issuedAt: json['issuedAt'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'challengeId': challengeId,
      'userId': userId,
      'coins': coins,
      'completedCriteria': completedCriteria,
      'discountOnProduct': discountOnProduct,
      'discountPercentage': discountPercentage,
      'voucherLink': voucherLink,
      'badgeTitle': badgeTitle,
      'badgeImage': badgeImage,
      'status': status,
      'claimedAt': claimedAt,
      'issuedAt': issuedAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
