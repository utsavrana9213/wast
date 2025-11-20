// class JoinChallengeModel {
//   bool? success;
//   dynamic status;
//   dynamic message;
//   List<JoinData>? data;
//
//   JoinChallengeModel({this.success, this.status, this.message, this.data});
//
//   JoinChallengeModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <JoinData>[];
//       json['data'].forEach((v) {
//         data!.add(JoinData.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['success'] = success;
//     data['status'] = status;
//     data['message'] = message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class JoinData {
//   dynamic sId;
//   dynamic userId;
//   ChallengeId? challengeId;
//   List<GoalProgress>? goalProgress;
//   dynamic status;
//   dynamic userRank;
//   dynamic createdAt;
//   dynamic updatedAt;
//   dynamic iV;
//   List<UserProfile>? userProfile;
//
//   JoinData(
//       {this.sId,
//         this.userId,
//         this.challengeId,
//         this.status,
//         this.goalProgress,
//         this.userRank,
//         this.createdAt,
//         this.updatedAt,
//         this.iV,
//         this.userProfile});
//
//   JoinData.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     userId = json['userId'];
//     challengeId = json['challengeId'] != null
//         ? ChallengeId.fromJson(json['challengeId'])
//         : null;
//     status = json['status'];
//     userRank = json['userRank'];
//     if (json['goalProgress'] != null) {
//       goalProgress = <GoalProgress>[];
//       json['goalProgress'].forEach((v) {
//         goalProgress!.add(GoalProgress.fromJson(v));
//       });
//     }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//     if (json['userProfile'] != null) {
//       userProfile = <UserProfile>[];
//       json['userProfile'].forEach((v) {
//         userProfile!.add(UserProfile.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['userId'] = userId;
//     if (challengeId != null) {
//       data['challengeId'] = challengeId!.toJson();
//     }
//     data['status'] = status;
//     data['userRank'] = userRank;
//     if (goalProgress != null) {
//       data['goalProgress'] = goalProgress!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     if (userProfile != null) {
//       data['userProfile'] = userProfile!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class ChallengeId {
//   dynamic sId;
//   dynamic title;
//   dynamic description;
//   dynamic challengeDetails;
//   dynamic startDate;
//   dynamic endDate;
//   // dynamic goal;
//   List<Goal>? goals;
//   dynamic goalType;
//   dynamic image;
//   dynamic totalParticipants;
//   dynamic distancePerDay;
//   dynamic rewardType;
//   dynamic sleepHoursPerDay;
//   dynamic stepsPerDay;
//   dynamic totalDistance;
//   dynamic totalSleepHours;
//   dynamic totalSteps;
//   dynamic status;
//   List<Rewards>? rewards;
//   dynamic createdAt;
//   dynamic updatedAt;
//   dynamic challengeImage;
//   dynamic baseUrl;
//   dynamic id;
//
//   ChallengeId(
//       {this.sId,
//         this.title,
//         this.description,
//         this.challengeDetails,
//         this.startDate,
//         this.endDate,
//         this.goals,
//         this.goalType,
//         this.image,
//         this.totalParticipants,
//         this.distancePerDay,
//         this.rewardType,
//         this.sleepHoursPerDay,
//         this.stepsPerDay,
//         this.totalDistance,
//         this.totalSleepHours,
//         this.totalSteps,
//         this.status,
//         this.rewards,
//         this.createdAt,
//         this.updatedAt,
//         this.challengeImage,
//         this.baseUrl,
//         this.id});
//
//   ChallengeId.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     title = json['title'];
//     description = json['description'];
//     challengeDetails = json['challengeDetails'];
//     startDate = json['startDate'];
//     endDate = json['endDate'];
//     if (json['goals'] != null) {
//       goals = <Goal>[];
//       json['goals'].forEach((v) {
//         goals!.add(Goal.fromJson(v));
//       });
//     }
//     // goal = json['goal'];
//     goalType = json['goalType'];
//     image = json['image'];
//     totalParticipants = json['totalParticipants'];
//     distancePerDay = json['distancePerDay'];
//     rewardType = json['rewardType'];
//     sleepHoursPerDay = json['sleepHoursPerDay'];
//     stepsPerDay = json['stepsPerDay'];
//     totalDistance = json['totalDistance'];
//     totalSleepHours = json['totalSleepHours'];
//     totalSteps = json['totalSteps'];
//     status = json['status'];
//
//     if (json['rewards'] != null) {
//       rewards = <Rewards>[];
//       json['rewards'].forEach((v) {
//         rewards!.add(Rewards.fromJson(v));
//       });
//     }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     challengeImage = json['challengeImage'];
//     baseUrl = json['baseUrl'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['title'] = title;
//     data['description'] = description;
//     data['challengeDetails'] = challengeDetails;
//     data['startDate'] = startDate;
//     data['endDate'] = endDate;
//     if (goals != null) {
//       data['rewards'] = goals!.map((v) => v.toJson()).toList();
//     }
//     // data['goal'] = this.goal;
//     data['goalType'] = goalType;
//     data['image'] = image;
//     data['totalParticipants'] = totalParticipants;
//     data['distancePerDay'] = distancePerDay;
//     data['rewardType'] = rewardType;
//     data['sleepHoursPerDay'] = sleepHoursPerDay;
//     data['stepsPerDay'] = stepsPerDay;
//     data['totalDistance'] = totalDistance;
//     data['totalSleepHours'] = totalSleepHours;
//     data['totalSteps'] = totalSteps;
//     data['status'] = status;
//     // if (this.Goal != null) {
//     if (rewards != null) {
//       data['rewards'] = rewards!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['challengeImage'] = challengeImage;
//     data['baseUrl'] = baseUrl;
//     data['id'] = id;
//     return data;
//   }
// }
//
// class Rewards {
//   dynamic badgeImage;
//   dynamic badgeTitle;
//   dynamic coins;
//   dynamic discountOnProduct;
//   dynamic discountPercentage;
//   dynamic rewardCriteria;
//   dynamic voucherLink;
//   dynamic sId;
//
//   Rewards(
//       {this.badgeImage,
//         this.badgeTitle,
//         this.coins,
//         this.discountOnProduct,
//         this.discountPercentage,
//         this.rewardCriteria,
//         this.voucherLink,
//         this.sId});
//
//   Rewards.fromJson(Map<String, dynamic> json) {
//     badgeImage = json['badgeImage'];
//     badgeTitle = json['badgeTitle'];
//     coins = json['coins'];
//     discountOnProduct = json['discountOnProduct'];
//     discountPercentage = json['discountPercentage'];
//     rewardCriteria = json['rewardCriteria'];
//     voucherLink = json['voucherLink'];
//     sId = json['_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['badgeImage'] = badgeImage;
//     data['badgeTitle'] = badgeTitle;
//     data['coins'] = coins;
//     data['discountOnProduct'] = discountOnProduct;
//     data['discountPercentage'] = discountPercentage;
//     data['rewardCriteria'] = rewardCriteria;
//     data['voucherLink'] = voucherLink;
//     data['_id'] = sId;
//     return data;
//   }
// }
//
// class UserProfile {
//   dynamic sId;
//   dynamic name;
//   dynamic email;
//   dynamic otp;
//   dynamic otpExpiry;
//   bool? isEmailVerified;
//   dynamic countryCode;
//   int? phoneNumber;
//   bool? isDeleted;
//   bool? isOnline;
//   bool? isDeactivated;
//   bool? isNotificationsEnabled;
//   dynamic lastLogin;
//   dynamic createdAt;
//   dynamic updatedAt;
//   int? iV;
//   dynamic profilePic;
//   bool? isDeletedByAdmin;
//   dynamic profilePicture;
//   dynamic id;
//
//   UserProfile(
//       {this.sId,
//         this.name,
//         this.email,
//         this.otp,
//         this.otpExpiry,
//         this.isEmailVerified,
//         this.countryCode,
//         this.phoneNumber,
//         this.isDeleted,
//         this.isOnline,
//         this.isDeactivated,
//         this.isNotificationsEnabled,
//         this.lastLogin,
//         this.createdAt,
//         this.updatedAt,
//         this.iV,
//         this.profilePic,
//         this.isDeletedByAdmin,
//         this.profilePicture,
//         this.id});
//
//   UserProfile.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     email = json['email'];
//     otp = json['otp'];
//     otpExpiry = json['otpExpiry'];
//     isEmailVerified = json['isEmailVerified'];
//     countryCode = json['countryCode'];
//     phoneNumber = json['phoneNumber'];
//     isDeleted = json['isDeleted'];
//     isOnline = json['isOnline'];
//     isDeactivated = json['isDeactivated'];
//     isNotificationsEnabled = json['isNotificationsEnabled'];
//     lastLogin = json['lastLogin'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//     profilePic = json['profilePic'];
//     isDeletedByAdmin = json['isDeletedByAdmin'];
//     profilePicture = json['profilePicture'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['email'] = email;
//     data['otp'] = otp;
//     data['otpExpiry'] = otpExpiry;
//     data['isEmailVerified'] = isEmailVerified;
//     data['countryCode'] = countryCode;
//     data['phoneNumber'] = phoneNumber;
//     data['isDeleted'] = isDeleted;
//     data['isOnline'] = isOnline;
//     data['isDeactivated'] = isDeactivated;
//     data['isNotificationsEnabled'] = isNotificationsEnabled;
//     data['lastLogin'] = lastLogin;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     data['profilePic'] = profilePic;
//     data['isDeletedByAdmin'] = isDeletedByAdmin;
//     data['profilePicture'] = profilePicture;
//     data['id'] = id;
//     return data;
//   }
// }
//
//
// class Goal {
//   final dynamic goal;
//   final dynamic goalType;
//   final int? target;
//   final dynamic id;
//
//   Goal({this.goal, this.goalType, this.target, this.id});
//
//   factory Goal.fromJson(Map<String, dynamic> json) {
//     return Goal(
//       goal: json['goal'] as dynamic,
//       goalType: json['goalType'] as dynamic,
//       target: json['target'] as int?,
//       id: json['_id'] as dynamic,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'goal': goal,
//       'goalType': goalType,
//       'target': target,
//       '_id': id,
//     };
//   }
// }
//
// class GoalProgress {
//   dynamic goal;
//   dynamic goalType;
//   int? target;
//   int? currentProgress;
//   bool? completed;
//   dynamic sId;
//
//   GoalProgress({
//     this.goal,
//     this.goalType,
//     this.target,
//     this.currentProgress,
//     this.completed,
//     this.sId,
//   });
//
//   GoalProgress.fromJson(Map<String, dynamic> json) {
//     goal = json['goal'];
//     goalType = json['goalType'];
//     target = json['target'];
//     currentProgress = json['currentProgress'];
//     completed = json['completed'];
//     sId = json['_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['goal'] = goal;
//     data['goalType'] = goalType;
//     data['target'] = target;
//     data['currentProgress'] = currentProgress;
//     data['completed'] = completed;
//     data['_id'] = sId;
//     return data;
//   }
// }
//
//
//
//
//

class JoinChallengeModel {
bool? success;
int? status;
String? message;
List<JoinData>? data;

JoinChallengeModel({
this.success,
this.status,
this.message,
this.data,
});

factory JoinChallengeModel.fromJson(Map<String, dynamic> json) {
return JoinChallengeModel(
success: json['success'] as bool?,
status: json['status'] as int?,
message: json['message'] as String?,
data: json['data'] != null
? (json['data'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => JoinData.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
);
}

Map<String, dynamic> toJson() {
return {
'success': success,
'status': status,
'message': message,
'data': data?.map((v) => v.toJson()).toList(),
};
}
}

class JoinData {
String? id;
String? userId;
ChallengeId? challengeId;
String? status;
int? userRank;
List<GoalProgress>? goalProgress;
DateTime? createdAt;
DateTime? updatedAt;
int? version;
List<UserProfile>? userProfile;

JoinData({
this.id,
this.userId,
this.challengeId,
this.status,
this.userRank,
this.goalProgress,
this.createdAt,
this.updatedAt,
this.version,
this.userProfile,
});

factory JoinData.fromJson(Map<String, dynamic> json) {
return JoinData(
id: json['_id'] as String?,
userId: json['userId'] as String?,
challengeId: json['challengeId'] != null
? ChallengeId.fromJson(json['challengeId'] as Map<String, dynamic>)
    : null,
status: json['status'] as String?,
userRank: json['userRank'] as int?,
goalProgress: json['goalProgress'] != null
? (json['goalProgress'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => GoalProgress.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
createdAt: json['createdAt'] != null
? DateTime.tryParse(json['createdAt'] as String)
    : null,
updatedAt: json['updatedAt'] != null
? DateTime.tryParse(json['updatedAt'] as String)
    : null,
version: json['__v'] as int?,
userProfile: json['userProfile'] != null
? (json['userProfile'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => UserProfile.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
);
}

Map<String, dynamic> toJson() {
return {
'_id': id,
'userId': userId,
'challengeId': challengeId?.toJson(),
'status': status,
'userRank': userRank,
'goalProgress': goalProgress?.map((v) => v.toJson()).toList(),
'createdAt': createdAt?.toIso8601String(),
'updatedAt': updatedAt?.toIso8601String(),
'__v': version,
'userProfile': userProfile?.map((v) => v.toJson()).toList(),
};
}
}

class ChallengeId {
String? id;
String? title;
String? description;
String? challengeDetails;
DateTime? startDate;
DateTime? endDate;
List<Goal>? goals;
String? image;
int? totalParticipants;
List<String>? rewardTypes;
int? distancePerDay;
int? sleepHoursPerDay;
int? stepsPerDay;
int? totalDistance;
int? totalSleepHours;
int? totalSteps;
String? status;
List<Reward>? rewards;
DateTime? createdAt;
DateTime? updatedAt;
String? challengeImage;
String? baseUrl;

ChallengeId({
this.id,
this.title,
this.description,
this.challengeDetails,
this.startDate,
this.endDate,
this.goals,
this.image,
this.totalParticipants,
this.rewardTypes,
this.distancePerDay,
this.sleepHoursPerDay,
this.stepsPerDay,
this.totalDistance,
this.totalSleepHours,
this.totalSteps,
this.status,
this.rewards,
this.createdAt,
this.updatedAt,
this.challengeImage,
this.baseUrl,
});

factory ChallengeId.fromJson(Map<String, dynamic> json) {
return ChallengeId(
id: json['_id'] as String? ?? json['id'] as String?,
title: json['title'] as String?,
description: json['description'] as String?,
challengeDetails: json['challengeDetails'] as String?,
startDate: json['startDate'] != null
? DateTime.tryParse(json['startDate'] as String)
    : null,
endDate: json['endDate'] != null
? DateTime.tryParse(json['endDate'] as String)
    : null,
goals: json['goals'] != null
? (json['goals'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => Goal.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
image: json['image'] as String?,
totalParticipants: json['totalParticipants'] as int?,
rewardTypes: json['rewardTypes'] != null
? (json['rewardTypes'] as List<dynamic>).cast<String>()
    : null,
distancePerDay: json['distancePerDay'] as int?,
sleepHoursPerDay: json['sleepHoursPerDay'] as int?,
stepsPerDay: json['stepsPerDay'] as int?,
totalDistance: json['totalDistance'] as int?,
totalSleepHours: json['totalSleepHours'] as int?,
totalSteps: json['totalSteps'] as int?,
status: json['status'] as String?,
rewards: json['rewards'] != null
? (json['rewards'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => Reward.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
createdAt: json['createdAt'] != null
? DateTime.tryParse(json['createdAt'] as String)
    : null,
updatedAt: json['updatedAt'] != null
? DateTime.tryParse(json['updatedAt'] as String)
    : null,
challengeImage: json['challengeImage'] as String?,
baseUrl: json['baseUrl'] as String?,
);
}

Map<String, dynamic> toJson() {
return {
'_id': id,
'title': title,
'description': description,
'challengeDetails': challengeDetails,
'startDate': startDate?.toIso8601String(),
'endDate': endDate?.toIso8601String(),
'goals': goals?.map((v) => v.toJson()).toList(),
'image': image,
'totalParticipants': totalParticipants,
'rewardTypes': rewardTypes,
'distancePerDay': distancePerDay,
'sleepHoursPerDay': sleepHoursPerDay,
'stepsPerDay': stepsPerDay,
'totalDistance': totalDistance,
'totalSleepHours': totalSleepHours,
'totalSteps': totalSteps,
'status': status,
'rewards': rewards?.map((v) => v.toJson()).toList(),
'createdAt': createdAt?.toIso8601String(),
'updatedAt': updatedAt?.toIso8601String(),
'challengeImage': challengeImage,
'baseUrl': baseUrl,
'id': id,
};
}
}

class Goal {
String? goal;
String? goalType;
int? target;
String? id;

Goal({
this.goal,
this.goalType,
this.target,
this.id,
});

factory Goal.fromJson(Map<String, dynamic> json) {
return Goal(
goal: json['goal'] as String?,
goalType: json['goalType'] as String?,
target: json['target'] as int?,
id: json['_id'] as String? ?? json['id'] as String?,
);
}

Map<String, dynamic> toJson() {
return {
'goal': goal,
'goalType': goalType,
'target': target,
'_id': id,
'id': id,
};
}
}

class GoalProgress {
  String? goal;
  String? goalType;
  int? target;
  int? currentProgress;
  bool? completed;
  String? id;

  GoalProgress({
    this.goal,
    this.goalType,
    this.target,
    this.currentProgress,
    this.completed,
    this.id,
  });

  factory GoalProgress.fromJson(Map<String, dynamic> json) {
    return GoalProgress(
      goal: json['goal'] as String?,
      goalType: json['goalType'] as String?,
      target: json['target'] as int?,
      currentProgress: json['currentProgress'] as int?,
      completed: json['completed'] as bool?,
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goal': goal,
      'goalType': goalType,
      'target': target,
      'currentProgress': currentProgress,
      'completed': completed,
      '_id': id,
    };
  }
}

class Reward {
String? badgeImage;
String? badgeTitle;
String? badgeId;
int? coins;
String? discountOnProduct;
int? discountPercentage;
int? rewardCriteria;
String? voucherLink;
String? goalId;
String? rewardType;
bool? isManuallyCreated;
DateTime? expiryDate;
int? discountAmount; // JSON uses "discountAmmount" (typo)
List<DiscountOnBrand>? discountOnBrands;
String? id;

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
this.expiryDate,
this.discountAmount,
this.discountOnBrands,
this.id,
});

factory Reward.fromJson(Map<String, dynamic> json) {
return Reward(
badgeImage: json['badgeImage'] as String?,
badgeTitle: json['badgeTitle'] as String?,
badgeId: json['badgeId'] as String?,
coins: json['coins'] as int?,
discountOnProduct: json['discountOnProduct'] as String?,
discountPercentage: json['discountPercentage'] as int?,
rewardCriteria: json['rewardCriteria'] as int?,
voucherLink: json['voucherLink'] as String?,
goalId: json['goalId'] as String?,
rewardType: json['rewardType'] as String?,
isManuallyCreated: json['isManuallyCreated'] as bool?,
expiryDate: json['expiryDate'] != null
? DateTime.tryParse(json['expiryDate'] as String)
    : null,
discountAmount: json['discountAmmount'] as int?, // Match JSON typo
discountOnBrands: json['discountOnBrands'] != null
? (json['discountOnBrands'] as List<dynamic>)
    .where((v) => v != null)
    .map((v) => DiscountOnBrand.fromJson(v as Map<String, dynamic>))
    .toList()
    : null,
id: json['_id'] as String?,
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
'expiryDate': expiryDate?.toIso8601String(),
'discountAmmount': discountAmount, // Match JSON typo
'discountOnBrands': discountOnBrands?.map((v) => v.toJson()).toList(),
'_id': id,
};
}
}

class DiscountOnBrand {
String? label;
String? value;

DiscountOnBrand({
this.label,
this.value,
});

factory DiscountOnBrand.fromJson(Map<String, dynamic> json) {
return DiscountOnBrand(
label: json['label'] as String?,
value: json['value'] as String?,
);
}

Map<String, dynamic> toJson() {
return {
'label': label,
'value': value,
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
