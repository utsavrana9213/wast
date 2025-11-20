class RewardModel {
  bool? success;
  int? status;
  String? message;
  List<RewardData>? data;

  RewardModel({this.success, this.status, this.message, this.data});

  RewardModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RewardData>[];
      json['data'].forEach((v) {
        data!.add(RewardData.fromJson(v));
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

class RewardData {
  dynamic sId;
  ChallengeId? challengeId;
  dynamic userId;
  dynamic coins;
  dynamic completedCriteria;
  dynamic discountOnProduct;
  dynamic discountPercentage;
  dynamic voucherLink;
  dynamic badgeTitle;
  dynamic badgeImage;
  dynamic status;
  dynamic claimedAt;
  dynamic issuedAt;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic iV;
  dynamic isGiftbit;

  RewardData({
    this.sId,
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
    this.iV,
    this.isGiftbit,
  });

  RewardData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    challengeId = json['challengeId'] != null
        ? ChallengeId.fromJson(json['challengeId'])
        : null;
    userId = json['userId'];
    coins = json['coins'];
    completedCriteria = json['completedCriteria'];
    discountOnProduct = json['discountOnProduct'];
    discountPercentage = json['discountPercentage'];
    voucherLink = json['voucherLink'];
    badgeTitle = json['badgeTitle'];
    badgeImage = json['badgeImage'];
    status = json['status'];
    claimedAt = json['claimedAt'];
    issuedAt = json['issuedAt'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    isGiftbit = json['isGiftbit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    if (challengeId != null) {
      data['challengeId'] = challengeId!.toJson();
    }
    data['userId'] = userId;
    data['coins'] = coins;
    data['completedCriteria'] = completedCriteria;
    data['discountOnProduct'] = discountOnProduct;
    data['discountPercentage'] = discountPercentage;
    data['voucherLink'] = voucherLink;
    data['badgeTitle'] = badgeTitle;
    data['badgeImage'] = badgeImage;
    data['status'] = status;
    data['claimedAt'] = claimedAt;
    data['issuedAt'] = issuedAt;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['isGiftbit'] = isGiftbit;
    return data;
  }
}

class ChallengeId {
  String? sId;
  String? title;
  String? description;
  String? startDate;
  String? endDate;
  String? goal;

  ChallengeId(
      {this.sId,
        this.title,
        this.description,
        this.startDate,
        this.endDate,
        this.goal});

  ChallengeId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    goal = json['goal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    data['description'] = description;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['goal'] = goal;
    return data;
  }
}
