class ChangeUserPassword {
  bool? success;
  int? status;
  String? message;
  Data? data;

  ChangeUserPassword({this.success, this.status, this.message, this.data});

  ChangeUserPassword.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? name;
  String? email;
  int? otp;
  String? otpExpiry;
  bool? isEmailVerified;
  String? password;
  String? countryCode;
  int? phoneNumber;
  bool? isDeleted;
  bool? isOnline;
  bool? isDeactivated;
  bool? isNotificationsEnabled;
  String? lastLogin;
  List<Devices>? devices;
  String? createdAt;
  String? updatedAt;
  int? iV;
  bool? isDeletedByAdmin;
  String? profilePic;

  Data(
      {this.sId,
        this.name,
        this.email,
        this.otp,
        this.otpExpiry,
        this.isEmailVerified,
        this.password,
        this.countryCode,
        this.phoneNumber,
        this.isDeleted,
        this.isOnline,
        this.isDeactivated,
        this.isNotificationsEnabled,
        this.lastLogin,
        this.devices,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.isDeletedByAdmin,
        this.profilePic});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    otp = json['otp'];
    otpExpiry = json['otpExpiry'];
    isEmailVerified = json['isEmailVerified'];
    password = json['password'];
    countryCode = json['countryCode'];
    phoneNumber = json['phoneNumber'];
    isDeleted = json['isDeleted'];
    isOnline = json['isOnline'];
    isDeactivated = json['isDeactivated'];
    isNotificationsEnabled = json['isNotificationsEnabled'];
    lastLogin = json['lastLogin'];
    if (json['devices'] != null) {
      devices = <Devices>[];
      json['devices'].forEach((v) {
        devices!.add(new Devices.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    isDeletedByAdmin = json['isDeletedByAdmin'];
    profilePic = json['profilePic'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['otp'] = this.otp;
    data['otpExpiry'] = this.otpExpiry;
    data['isEmailVerified'] = this.isEmailVerified;
    data['password'] = this.password;
    data['countryCode'] = this.countryCode;
    data['phoneNumber'] = this.phoneNumber;
    data['isDeleted'] = this.isDeleted;
    data['isOnline'] = this.isOnline;
    data['isDeactivated'] = this.isDeactivated;
    data['isNotificationsEnabled'] = this.isNotificationsEnabled;
    data['lastLogin'] = this.lastLogin;
    if (this.devices != null) {
      data['devices'] = this.devices!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['isDeletedByAdmin'] = this.isDeletedByAdmin;
    data['profilePic'] = this.profilePic;
    return data;
  }
}

class Devices {
  String? deviceType;
  String? deviceToken;
  String? deviceId;
  String? loginTimeStamp;
  String? sId;

  Devices(
      {this.deviceType,
        this.deviceToken,
        this.deviceId,
        this.loginTimeStamp,
        this.sId});

  Devices.fromJson(Map<String, dynamic> json) {
    deviceType = json['deviceType'];
    deviceToken = json['deviceToken'];
    deviceId = json['deviceId'];
    loginTimeStamp = json['loginTimeStamp'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['deviceType'] = this.deviceType;
    data['deviceToken'] = this.deviceToken;
    data['deviceId'] = this.deviceId;
    data['loginTimeStamp'] = this.loginTimeStamp;
    data['_id'] = this.sId;
    return data;
  }
}
