// class EditProfileModel {
//   bool? success;
//   int? status;
//   String? message;
//   Data? data;
//
//   EditProfileModel({this.success, this.status, this.message, this.data});
//
//   EditProfileModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   UpdatedUser? updatedUser;
//
//   Data({this.updatedUser});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     updatedUser = json['updatedUser'] != null
//         ? new UpdatedUser.fromJson(json['updatedUser'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.updatedUser != null) {
//       data['updatedUser'] = this.updatedUser!.toJson();
//     }
//     return data;
//   }
// }
//
// class UpdatedUser {
//   dynamic sId;
//   dynamic name;
//   dynamic email;
//   dynamic profilePic;
//   dynamic otp;
//   dynamic otpExpiry;
//   dynamic isEmailVerified;
//   dynamic countryCode;
//   dynamic phoneNumber;
//   bool? isDeleted;
//   bool? isDeletedByAdmin;
//   bool? isOnline;
//   bool? isDeactivated;
//   bool? isNotificationsEnabled;
//   dynamic lastLogin;
//   dynamic socialType;
//   dynamic socialId;
//   List<Devices>? devices;
//   dynamic createdAt;
//   dynamic updatedAt;
//   dynamic referralNumber;
//   int? iV;
//   dynamic refferedBy;
//   dynamic profilePicture;
//   dynamic id;
//
//   UpdatedUser(
//       {this.sId,
//         this.name,
//         this.email,
//         this.profilePic,
//         this.otp,
//         this.otpExpiry,
//         this.isEmailVerified,
//         this.countryCode,
//         this.phoneNumber,
//         this.isDeleted,
//         this.isDeletedByAdmin,
//         this.isOnline,
//         this.isDeactivated,
//         this.isNotificationsEnabled,
//         this.lastLogin,
//         this.socialType,
//         this.socialId,
//         this.devices,
//         this.createdAt,
//         this.updatedAt,
//         this.referralNumber,
//         this.iV,
//         this.refferedBy,
//         this.profilePicture,
//         this.id});
//
//   UpdatedUser.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     email = json['email'];
//     profilePic = json['profilePic'];
//     otp = json['otp'];
//     otpExpiry = json['otpExpiry'];
//     isEmailVerified = json['isEmailVerified'];
//     countryCode = json['countryCode'];
//     phoneNumber = json['phoneNumber'];
//     isDeleted = json['isDeleted'];
//     isDeletedByAdmin = json['isDeletedByAdmin'];
//     isOnline = json['isOnline'];
//     isDeactivated = json['isDeactivated'];
//     isNotificationsEnabled = json['isNotificationsEnabled'];
//     lastLogin = json['lastLogin'];
//     socialType = json['socialType'];
//     socialId = json['socialId'];
//     if (json['devices'] != null) {
//       devices = <Devices>[];
//       json['devices'].forEach((v) {
//         devices!.add(new Devices.fromJson(v));
//       });
//     }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     referralNumber = json['referralNumber'];
//     iV = json['__v'];
//     refferedBy = json['refferedBy'];
//     profilePicture = json['profilePicture'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['name'] = this.name;
//     data['email'] = this.email;
//     data['profilePic'] = this.profilePic;
//     data['otp'] = this.otp;
//     data['otpExpiry'] = this.otpExpiry;
//     data['isEmailVerified'] = this.isEmailVerified;
//     data['countryCode'] = this.countryCode;
//     data['phoneNumber'] = this.phoneNumber;
//     data['isDeleted'] = this.isDeleted;
//     data['isDeletedByAdmin'] = this.isDeletedByAdmin;
//     data['isOnline'] = this.isOnline;
//     data['isDeactivated'] = this.isDeactivated;
//     data['isNotificationsEnabled'] = this.isNotificationsEnabled;
//     data['lastLogin'] = this.lastLogin;
//     data['socialType'] = this.socialType;
//     data['socialId'] = this.socialId;
//     if (this.devices != null) {
//       data['devices'] = this.devices!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     data['referralNumber'] = this.referralNumber;
//     data['__v'] = this.iV;
//     data['refferedBy'] = this.refferedBy;
//     data['profilePicture'] = this.profilePicture;
//     data['id'] = this.id;
//     return data;
//   }
// }
//
// class Devices {
//   String? deviceType;
//   String? deviceToken;
//   String? deviceId;
//   String? loginTimeStamp;
//   String? sId;
//   String? id;
//
//   Devices(
//       {this.deviceType,
//         this.deviceToken,
//         this.deviceId,
//         this.loginTimeStamp,
//         this.sId,
//         this.id});
//
//   Devices.fromJson(Map<String, dynamic> json) {
//     deviceType = json['deviceType'];
//     deviceToken = json['deviceToken'];
//     deviceId = json['deviceId'];
//     loginTimeStamp = json['loginTimeStamp'];
//     sId = json['_id'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['deviceType'] = this.deviceType;
//     data['deviceToken'] = this.deviceToken;
//     data['deviceId'] = this.deviceId;
//     data['loginTimeStamp'] = this.loginTimeStamp;
//     data['_id'] = this.sId;
//     data['id'] = this.id;
//     return data;
//   }
// }


class EditProfileModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  EditProfileModel({this.success, this.status, this.message, this.data});

  EditProfileModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  bool? isDeletedByAdmin;
  String? sId;
  String? name;
  String? email;
  dynamic? otp;
  dynamic? otpExpiry;
  bool? isEmailVerified;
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
  String? profilePic;
  dynamic refferedBy;
  String? profilePicture;

  Data(
      {this.isDeletedByAdmin,
        this.sId,
        this.name,
        this.email,
        this.otp,
        this.otpExpiry,
        this.isEmailVerified,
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
        this.profilePic,
        this.refferedBy,
        this.profilePicture,
      });



  Data.fromJson(Map<String, dynamic> json) {
    isDeletedByAdmin = json['isDeletedByAdmin'];
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    otp = json['otp'];
    otpExpiry = json['otpExpiry'];
    isEmailVerified = json['isEmailVerified'];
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
    profilePic = json['profilePic'];
    refferedBy = json['refferedBy'];
    profilePicture = json['profilePicture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isDeletedByAdmin'] = isDeletedByAdmin;
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['otp'] = otp;
    data['otpExpiry'] = otpExpiry;
    data['isEmailVerified'] = isEmailVerified;
    data['countryCode'] = countryCode;
    data['phoneNumber'] = phoneNumber;
    data['isDeleted'] = isDeleted;
    data['isOnline'] = isOnline;
    data['isDeactivated'] = isDeactivated;
    data['isNotificationsEnabled'] = isNotificationsEnabled;
    data['lastLogin'] = lastLogin;
    if (devices != null) {
      data['devices'] = devices!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['profilePic'] = profilePic;
    data['refferedBy'] = refferedBy;
    data['profilePicture'] = profilePicture;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['deviceType'] = deviceType;
    data['deviceToken'] = deviceToken;
    data['deviceId'] = deviceId;
    data['loginTimeStamp'] = loginTimeStamp;
    data['_id'] = sId;
    return data;
  }
}
