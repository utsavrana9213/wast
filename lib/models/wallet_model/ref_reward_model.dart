class RefRewardModel {
  bool? success;
  Response? response;
  String? message;
  int? status;

  RefRewardModel({this.success, this.response, this.message, this.status});

  RefRewardModel.fromJson(Map<String, dynamic> json) {
    success = json['SUCCESS'];
    response = json['response'] != null
        ? new Response.fromJson(json['response'])
        : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SUCCESS'] = success;
    if (response != null) {
      data['response'] = response!.toJson();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class Response {
  String? sId;
  String? type;
  int? coins;

  Response({this.sId, this.type, this.coins});

  Response.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    type = json['type'];
    coins = json['coins'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['type'] = type;
    data['coins'] = coins;
    return data;
  }
}
