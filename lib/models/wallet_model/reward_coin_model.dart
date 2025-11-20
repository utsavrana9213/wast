class RewardCoinsModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;

  RewardCoinsModel({this.success, this.status, this.message, this.data});

  RewardCoinsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  dynamic sId;
  dynamic userId;
  dynamic coins;
  dynamic status;
  dynamic claimedAt;
  dynamic issuedAt;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic iV;

  Data(
      {this.sId,
        this.userId,
        this.coins,
        this.status,
        this.claimedAt,
        this.issuedAt,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    coins = json['coins'];
    status = json['status'];
    claimedAt = json['claimedAt'];
    issuedAt = json['issuedAt'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    data['coins'] = this.coins;
    data['status'] = this.status;
    data['claimedAt'] = this.claimedAt;
    data['issuedAt'] = this.issuedAt;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}
