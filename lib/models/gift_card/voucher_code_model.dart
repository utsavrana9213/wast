
class VoucherModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  VoucherModel({this.success, this.status, this.message, this.data});

  VoucherModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  {};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (data['data'] != null) {
      data['data'] = Data().toJson();
    }
    return data;
  }
}

class Data {
  String? voucherCode;
  String? voucherLink;

  Data({this.voucherCode, this.voucherLink});

  Data.fromJson(Map<String, dynamic> json) {
    voucherCode = json['voucherCode'];
    voucherLink = json['voucherLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['voucherCode'] = voucherCode;
    data['voucherLink'] = voucherLink;
    return data;
  }
}