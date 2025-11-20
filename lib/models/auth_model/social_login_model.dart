class SocialLoginModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  SocialLoginModel({this.success, this.status, this.message, this.data});

  SocialLoginModel.fromJson(Map<String, dynamic> json) {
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
  User? user;
  String? token;

  Data({this.user, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class User {
  String? sId;
  String? name;
  String? email;
  dynamic profilePic;
  dynamic referralNumber;
  dynamic refferedBy;
  dynamic otp;
  dynamic otpExpiry;
  bool? isEmailVerified;
  String? countryCode;
  dynamic phoneNumber;
  bool? isDeleted;
  bool? isDeletedByAdmin;
  bool? isOnline;
  bool? isDeactivated;
  bool? isNotificationsEnabled;
  String? lastLogin;
  String? socialType;
  String? socialId;
  List<Devices>? devices;
  String? createdAt;
  String? updatedAt;
  int? iV;
  dynamic profilePicture;
  String? id;

  User(
      {this.sId,
        this.name,
        this.email,
        this.profilePic,
        this.referralNumber,
        this.refferedBy,
        this.otp,
        this.otpExpiry,
        this.isEmailVerified,
        this.countryCode,
        this.phoneNumber,
        this.isDeleted,
        this.isDeletedByAdmin,
        this.isOnline,
        this.isDeactivated,
        this.isNotificationsEnabled,
        this.lastLogin,
        this.socialType,
        this.socialId,
        this.devices,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.profilePicture,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    profilePic = json['profilePic'];
    referralNumber = json['referralNumber'];
    refferedBy = json['refferedBy'];
    otp = json['otp'];
    otpExpiry = json['otpExpiry'];
    isEmailVerified = json['isEmailVerified'];
    countryCode = json['countryCode'];
    phoneNumber = json['phoneNumber'];
    isDeleted = json['isDeleted'];
    isDeletedByAdmin = json['isDeletedByAdmin'];
    isOnline = json['isOnline'];
    isDeactivated = json['isDeactivated'];
    isNotificationsEnabled = json['isNotificationsEnabled'];
    lastLogin = json['lastLogin'];
    socialType = json['socialType'];
    socialId = json['socialId'];
    if (json['devices'] != null) {
      devices = <Devices>[];
      json['devices'].forEach((v) {
        devices!.add(new Devices.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    profilePicture = json['profilePicture'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['profilePic'] = this.profilePic;
    data['referralNumber'] = this.referralNumber;
    data['refferedBy'] = this.refferedBy;
    data['otp'] = this.otp;
    data['otpExpiry'] = this.otpExpiry;
    data['isEmailVerified'] = this.isEmailVerified;
    data['countryCode'] = this.countryCode;
    data['phoneNumber'] = this.phoneNumber;
    data['isDeleted'] = this.isDeleted;
    data['isDeletedByAdmin'] = this.isDeletedByAdmin;
    data['isOnline'] = this.isOnline;
    data['isDeactivated'] = this.isDeactivated;
    data['isNotificationsEnabled'] = this.isNotificationsEnabled;
    data['lastLogin'] = this.lastLogin;
    data['socialType'] = this.socialType;
    data['socialId'] = this.socialId;
    if (this.devices != null) {
      data['devices'] = this.devices!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['profilePicture'] = this.profilePicture;
    data['id'] = this.id;
    return data;
  }
}

class Devices {
  String? deviceType;
  String? deviceToken;
  String? deviceId;
  String? loginTimeStamp;
  String? sId;
  String? id;

  Devices(
      {this.deviceType,
        this.deviceToken,
        this.deviceId,
        this.loginTimeStamp,
        this.sId,
        this.id});

  Devices.fromJson(Map<String, dynamic> json) {
    deviceType = json['deviceType'];
    deviceToken = json['deviceToken'];
    deviceId = json['deviceId'];
    loginTimeStamp = json['loginTimeStamp'];
    sId = json['_id'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['deviceType'] = this.deviceType;
    data['deviceToken'] = this.deviceToken;
    data['deviceId'] = this.deviceId;
    data['loginTimeStamp'] = this.loginTimeStamp;
    data['_id'] = this.sId;
    data['id'] = this.id;
    return data;
  }
}
