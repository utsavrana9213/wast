class WallerRewardClaimModel {
  bool? success;
  int? status;
  String? message;
  dynamic voucherLink;

  WallerRewardClaimModel({this.success, this.status, this.message});

  WallerRewardClaimModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    voucherLink = json['voucherLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    data['voucherLink'] = voucherLink;
    return data;
  }
}
