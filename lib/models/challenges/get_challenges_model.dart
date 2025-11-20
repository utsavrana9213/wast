
class GetChallengeModel {
  final bool? success;
  final int? status;
  final String? message;
  final List<Challenge>? data;

  GetChallengeModel({this.success, this.status, this.message, this.data});

  factory GetChallengeModel.fromJson(Map<String, dynamic> json) {
    return GetChallengeModel(
      success: json['success'] as bool?,
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: (json['data'] as List?)?.map((e) => Challenge.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status': status,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class Challenge {
  final String? id;
  final String? title;
  final String? description;
  final String? challengeDetails;
  final String? startDate;
  final String? endDate;
  final List<Goal>? goals;
  final String? image;
  final int? totalParticipants;
  final int? distancePerDay;
  final List<String>? rewardTypes;  // <-- FIXED: List<String>
  final int? sleepHoursPerDay;
  final int? stepsPerDay;
  final int? totalDistance;
  final int? totalSleepHours;
  final int? totalSteps;
  final List<Reward>? rewards;
  final String? createdAt;
  final String? updatedAt;
  final String? challengeImage;
  final String? baseUrl;
  final List<String?>? challengeBadgeImage;
  final List<UserProfile>? userProfile;
  final dynamic tag;

  Challenge({
    this.id,
    this.title,
    this.description,
    this.challengeDetails,
    this.startDate,
    this.endDate,
    this.goals,              // updated
    this.image,
    this.totalParticipants,
    this.distancePerDay,
    this.rewardTypes,        // updated
    this.sleepHoursPerDay,
    this.stepsPerDay,
    this.totalDistance,
    this.totalSleepHours,
    this.totalSteps,
    this.rewards,
    this.createdAt,
    this.updatedAt,
    this.baseUrl,
    this.challengeImage,
    this.challengeBadgeImage,
    this.userProfile,
    this.tag,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
        id: json['_id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        challengeDetails: json['challengeDetails'] as String?,
        startDate: json['startDate'] as String?,
        endDate: json['endDate'] as String?,
        goals: (json['goals'] as List?)?.map((e) => Goal.fromJson(e)).toList(),     // updated
        image: json['image'] as String?,
        totalParticipants: json['totalParticipants'] as int?,
        distancePerDay: json['distancePerDay'] as int?,
        rewardTypes: (json['rewardTypes'] as List?)?.map((e) => e as String).toList(), // updated
        sleepHoursPerDay: json['sleepHoursPerDay'] as int?,
        stepsPerDay: json['stepsPerDay'] as int?,
        totalDistance: json['totalDistance'] as int?,
        totalSleepHours: json['totalSleepHours'] as int?,
        totalSteps: json['totalSteps'] as int?,
        rewards: (json['rewards'] as List?)?.map((e) => Reward.fromJson(e)).toList(),
        createdAt: json['createdAt'] as String?,
        updatedAt: json['updatedAt'] as String?,
        baseUrl: json['baseUrl'] as String?,
        challengeImage: json['challengeImage'] as String?,
        challengeBadgeImage: (json['challengeBadgeImage'] as List?)?.map((e) => e as String?).toList(),
        userProfile: (json['userProfile'] as List?)?.map((e) => e == null ? null : UserProfile.fromJson(e)).whereType<UserProfile>().toList(),
        tag: json['tag']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'challengeDetails': challengeDetails,
      'startDate': startDate,
      'endDate': endDate,
      'goals': goals?.map((e) => e.toJson()).toList(), // updated
      'image': image,
      'totalParticipants': totalParticipants,
      'distancePerDay': distancePerDay,
      'rewardTypes': rewardTypes, // updated
      'sleepHoursPerDay': sleepHoursPerDay,
      'stepsPerDay': stepsPerDay,
      'totalDistance': totalDistance,
      'totalSleepHours': totalSleepHours,
      'totalSteps': totalSteps,
      'rewards': rewards?.map((e) => e.toJson()).toList(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'baseUrl': baseUrl,
      'challengeImage': challengeImage,
      'challengeBadgeImage': challengeBadgeImage,
      'userProfile': userProfile?.map((e) => e.toJson()).toList(),
      'tag': tag
    };
  }
}


class Goal {
  final String? goal;
  final String? goalType;
  final int? target;
  final String? id;

  Goal({this.goal, this.goalType, this.target, this.id});

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      goal: json['goal'] as String?,
      goalType: json['goalType'] as String?,
      target: json['target'] as int?,
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goal': goal,
      'goalType': goalType,
      'target': target,
      '_id': id,
    };
  }
}

class Reward {
  final dynamic badgeImage;
  final dynamic badgeTitle;
  final dynamic badgeId;
  final dynamic coins;
  final dynamic discountOnProduct;
  final dynamic discountPercentage;
  final dynamic rewardCriteria;
  final dynamic voucherLink;
  final dynamic goalId;
  final dynamic rewardType;
  final dynamic isManuallyCreated;
  final dynamic discountOnBrands;
  final dynamic expiryDate;
  final dynamic discountAmmount;
  final dynamic id;

  Reward({
    this.badgeImage,
    this.badgeTitle,
    this.badgeId,
    this.coins,
    this.discountOnProduct,
    this.discountPercentage,
    this.rewardCriteria,
    this.voucherLink,
    this.goalId,
    this.rewardType,
    this.isManuallyCreated,
    this.discountOnBrands,
    this.expiryDate,
    this.discountAmmount,
    this.id,
  });

  factory Reward.fromJson(Map<String, dynamic> json) {
    return Reward(
      badgeImage: json['badgeImage'],
      badgeTitle: json['badgeTitle'],
      badgeId: json['badgeId'],
      coins: json['coins'],
      discountOnProduct: json['discountOnProduct'],
      discountPercentage: json['discountPercentage'],
      rewardCriteria: json['rewardCriteria'],
      voucherLink: json['voucherLink'],
      goalId: json['goalId'],
      rewardType: json['rewardType'],
      isManuallyCreated: json['isManuallyCreated'],
      discountOnBrands: json['discountOnBrands'],
      expiryDate: json['expiryDate'],
      discountAmmount: json['discountAmmount'],
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'badgeImage': badgeImage,
      'badgeTitle': badgeTitle,
      'badgeId': badgeId,
      'coins': coins,
      'discountOnProduct': discountOnProduct,
      'discountPercentage': discountPercentage,
      'rewardCriteria': rewardCriteria,
      'voucherLink': voucherLink,
      'goalId': goalId,
      'rewardType': rewardType,
      'isManuallyCreated': isManuallyCreated,
      'discountOnBrands': discountOnBrands,
      'expiryDate': expiryDate,
      'discountAmmount': discountAmmount,
      '_id': id,
    };
  }
}

class UserProfile {
  String? id;
  String? name;
  String? email;
  dynamic profilePic;
  String? otp;
  DateTime? otpExpiry;
  bool? isEmailVerified;
  String? countryCode;
  int? phoneNumber;
  bool? isDeleted;
  bool? isDeletedByAdmin;
  bool? isOnline;
  bool? isDeactivated;
  bool? isNotificationsEnabled;
  DateTime? lastLogin;
  String? socialType;
  String? socialId;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? version;
  dynamic profilePicture;

  UserProfile({
    this.id,
    this.name,
    this.email,
    this.profilePic,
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
    this.createdAt,
    this.updatedAt,
    this.version,
    this.profilePicture,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['_id'] as String? ?? json['id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      profilePic: json['profilePic'] as String?,
      otp: json['otp'] as String?,
      otpExpiry: json['otpExpiry'] != null
          ? DateTime.tryParse(json['otpExpiry'] as String)
          : null,
      isEmailVerified: json['isEmailVerified'] as bool?,
      countryCode: json['countryCode'] as String?,
      phoneNumber: json['phoneNumber'] as int?,
      isDeleted: json['isDeleted'] as bool?,
      isDeletedByAdmin: json['isDeletedByAdmin'] as bool?,
      isOnline: json['isOnline'] as bool?,
      isDeactivated: json['isDeactivated'] as bool?,
      isNotificationsEnabled: json['isNotificationsEnabled'] as bool?,
      lastLogin: json['lastLogin'] != null
          ? DateTime.tryParse(json['lastLogin'] as String)
          : null,
      socialType: json['socialType'] as String?,
      socialId: json['socialId'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
      version: json['__v'] as int?,
      profilePicture: json['profilePicture'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'profilePic': profilePic,
      'otp': otp,
      'otpExpiry': otpExpiry?.toIso8601String(),
      'isEmailVerified': isEmailVerified,
      'countryCode': countryCode,
      'phoneNumber': phoneNumber,
      'isDeleted': isDeleted,
      'isDeletedByAdmin': isDeletedByAdmin,
      'isOnline': isOnline,
      'isDeactivated': isDeactivated,
      'isNotificationsEnabled': isNotificationsEnabled,
      'lastLogin': lastLogin?.toIso8601String(),
      'socialType': socialType,
      'socialId': socialId,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': version,
      'profilePicture': profilePicture,
      'id': id,
    };
  }
}

// class Reward {
//   final String? badgeImage;
//   final String? badgeTitle;
//   final int? coins;
//   final String? discountOnProduct;
//   final int? discountPercentage;
//   final dynamic rewardCriteria;
//   final String? voucherLink;
//   final String? id;
//
//   Reward({
//     this.badgeImage,
//     this.badgeTitle,
//     this.coins,
//     this.discountOnProduct,
//     this.discountPercentage,
//     this.rewardCriteria,
//     this.voucherLink,
//     this.id,
//   });
//
//   factory Reward.fromJson(Map<String, dynamic> json) {
//     return Reward(
//       badgeImage: json['badgeImage'] as String?,
//       badgeTitle: json['badgeTitle'] as String?,
//       coins: json['coins'] as int?,
//       discountOnProduct: json['discountOnProduct'] as String?,
//       discountPercentage: json['discountPercentage'] as int?,
//       rewardCriteria: json['rewardCriteria'] as int?,
//       voucherLink: json['voucherLink'] as String?,
//       id: json['_id'] as String?,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'badgeImage': badgeImage,
//       'badgeTitle': badgeTitle,
//       'coins': coins,
//       'discountOnProduct': discountOnProduct,
//       'discountPercentage': discountPercentage,
//       'rewardCriteria': rewardCriteria,
//       'voucherLink': voucherLink,
//       '_id': id,
//     };
//   }
// }

// class UserProfile {
//   final String? id;
//   final String? name;
//   final String? email;
//   final String? countryCode;
//   final int? phoneNumber;
//   final bool? isEmailVerified;
//   final bool? isDeleted;
//   final bool? isOnline;
//   final bool? isDeactivated;
//   final bool? isNotificationsEnabled;
//   final String? lastLogin;
//   final String? createdAt;
//   final String? updatedAt;
//   final String? profilePicture;
//
//   UserProfile({
//     this.id,
//     this.name,
//     this.email,
//     this.countryCode,
//     this.phoneNumber,
//     this.isEmailVerified,
//     this.isDeleted,
//     this.isOnline,
//     this.isDeactivated,
//     this.isNotificationsEnabled,
//     this.lastLogin,
//     this.createdAt,
//     this.updatedAt,
//     this.profilePicture,
//   });
//
//   factory UserProfile.fromJson(Map<String, dynamic> json) {
//     return UserProfile(
//       id: json['_id'] as String?,
//       name: json['name'] as String?,
//       email: json['email'] as String?,
//       countryCode: json['countryCode'] as String?,
//       phoneNumber: json['phoneNumber'] as int?,
//       isEmailVerified: json['isEmailVerified'] as bool?,
//       isDeleted: json['isDeleted'] as bool?,
//       isOnline: json['isOnline'] as bool?,
//       isDeactivated: json['isDeactivated'] as bool?,
//       isNotificationsEnabled: json['isNotificationsEnabled'] as bool?,
//       lastLogin: json['lastLogin'] as String?,
//       createdAt: json['createdAt'] as String?,
//       updatedAt: json['updatedAt'] as String?,
//       profilePicture: json['profilePicture'] as String?,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'name': name,
//       'email': email,
//       'countryCode': countryCode,
//       'phoneNumber': phoneNumber,
//       'isEmailVerified': isEmailVerified,
//       'isDeleted': isDeleted,
//       'isOnline': isOnline,
//       'isDeactivated': isDeactivated,
//       'isNotificationsEnabled': isNotificationsEnabled,
//       'lastLogin': lastLogin,
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       'profilePicture': profilePicture,
//     };
//   }
// }
