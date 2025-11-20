class GetNotificationModel {
  bool? success;
  List<GetNotificationData>? data;
  String? message;

  GetNotificationModel({this.success, this.data, this.message});

  GetNotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <GetNotificationData>[];
      json['data'].forEach((v) {
        data!.add(GetNotificationData.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class GetNotificationData {
  String? sId;
  String? userId;
  bool? allPushNotifications;
  bool? challangeAlerts;
  bool? rewardAlerts;
  bool? deviceUpdates;
  int? iV;

  GetNotificationData(
      {this.sId,
        this.userId,
        this.allPushNotifications,
        this.challangeAlerts,
        this.rewardAlerts,
        this.deviceUpdates,
        this.iV});

  GetNotificationData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    allPushNotifications = json['allPushNotifications'];
    challangeAlerts = json['challangeAlerts'];
    rewardAlerts = json['rewardAlerts'];
    deviceUpdates = json['deviceUpdates'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['allPushNotifications'] = allPushNotifications;
    data['challangeAlerts'] = challangeAlerts;
    data['rewardAlerts'] = rewardAlerts;
    data['deviceUpdates'] = deviceUpdates;
    data['__v'] = iV;
    return data;
  }
}
