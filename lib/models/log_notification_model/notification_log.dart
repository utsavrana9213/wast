class NotificationLogModel {
  bool? success;
  Data? data;
  String? message;

  NotificationLogModel({this.success, this.data, this.message});

  NotificationLogModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  List<Notifications>? notifications;
  int? notificationCount;
  int? totalPages;
  int? totalItems;
  int? currentPage;

  Data(
      {this.notifications,
        this.notificationCount,
        this.totalPages,
        this.totalItems,
        this.currentPage});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
    notificationCount = json['notificationCount'];
    totalPages = json['totalPages'];
    totalItems = json['totalItems'];
    currentPage = json['currentPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    data['notificationCount'] = this.notificationCount;
    data['totalPages'] = this.totalPages;
    data['totalItems'] = this.totalItems;
    data['currentPage'] = this.currentPage;
    return data;
  }
}

class Notifications {
  String? sId;
  String? user;
  String? content;
  bool? isReaded;
  String? createdAt;
  String? navigatorKey;

  Notifications({this.sId, this.user, this.content, this.isReaded, this.createdAt, this.navigatorKey});

  Notifications.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'];
    content = json['content'];
    isReaded = json['isReaded'];
    createdAt = json['createdAt'];
    navigatorKey = json['navigatorKey'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['user'] = this.user;
    data['content'] = this.content;
    data['isReaded'] = this.isReaded;
    data['createdAt'] = this.createdAt;
    data['navigatorKey'] = this.navigatorKey;
    return data;
  }
}
