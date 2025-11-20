// class UpcomingChallengeModel {
//   bool? success;
//   dynamic status;
//   String? message;
//   List<Data>? data;
//
//   UpcomingChallengeModel({this.success, this.status, this.message, this.data});
//
//   UpcomingChallengeModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(Data.fromJson(v));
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
// class Data {
//   String? sId;
//   String? title;
//   String? description;
//   String? challengeDetails;
//   String? startDate;
//   String? endDate;
//   String? goal;
//   String? goalType;
//   String? image;
//   dynamic totalParticipants;
//   dynamic distancePerDay;
//   String? rewardType;
//   dynamic sleepHoursPerDay;
//   dynamic stepsPerDay;
//   dynamic totalDistance;
//   dynamic totalSleepHours;
//   dynamic totalSteps;
//   String? status;
//   List<Rewards>? rewards;
//   String? createdAt;
//   String? updatedAt;
//   String? challengeImage;
//   String? baseUrl;
//   String? id;
//   List<UserProfile>? userProfile;
//   dynamic tag;
//
//   Data(
//       {this.sId,
//         this.title,
//         this.description,
//         this.challengeDetails,
//         this.startDate,
//         this.endDate,
//         this.goal,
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
//         this.id,
//         this.userProfile,
//         this.tag
//       });
//
//   Data.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     title = json['title'];
//     description = json['description'];
//     challengeDetails = json['challengeDetails'];
//     startDate = json['startDate'];
//     endDate = json['endDate'];
//     goal = json['goal'];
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
//     if (json['userProfile'] != null) {
//       userProfile = <UserProfile>[];
//       json['userProfile'].forEach((v) {
//         userProfile!.add(UserProfile.fromJson(v));
//       });
//     }
//     tag = json['tag'];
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
//     data['goal'] = goal;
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
//     if (rewards != null) {
//       data['rewards'] = rewards!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['challengeImage'] = challengeImage;
//     data['baseUrl'] = baseUrl;
//     data['id'] = id;
//     if (userProfile != null) {
//       data['userProfile'] = userProfile!.map((v) => v.toJson()).toList();
//     }
//     data['tag'] = tag;
//
//     return data;
//   }
// }
//
// class Rewards {
//   String? badgeImage;
//   String? badgeTitle;
//   dynamic coins;
//   String? discountOnProduct;
//   dynamic discountPercentage;
//   dynamic rewardCriteria;
//   String? voucherLink;
//   String? sId;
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
//   String? sId;
//   String? name;
//   String? email;
//   dynamic otp;
//   dynamic otpExpiry;
//   bool? isEmailVerified;
//   String? countryCode;
//   dynamic phoneNumber;
//   bool? isDeleted;
//   bool? isOnline;
//   bool? isDeactivated;
//   bool? isNotificationsEnabled;
//   String? lastLogin;
//   String? createdAt;
//   String? updatedAt;
//   dynamic iV;
//   String? profilePic;
//   bool? isDeletedByAdmin;
//   String? profilePicture;
//   String? id;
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


class UpcomingChallengeModel {
  bool? success;
  dynamic status;
  String? message;
  List<ChallengeData>? data;

  UpcomingChallengeModel({this.success, this.status, this.message, this.data});

  UpcomingChallengeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ChallengeData>[];
      json['data'].forEach((v) {
        data!.add(ChallengeData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChallengeData {
  String? id;
  String? title;
  String? description;
  String? challengeDetails;
  String? startDate;
  String? endDate;
  List<Goal>? goals;
  String? image;
  int? totalParticipants;
  int? distancePerDay;
  List<String>? rewardTypes;
  int? sleepHoursPerDay;
  int? stepsPerDay;
  int? totalDistance;
  int? totalSleepHours;
  int? totalSteps;
  String? status;
  List<Reward>? rewards;
  String? createdAt;
  String? updatedAt;
  String? challengeImage;
  String? baseUrl;
  List<UserProfile>? userProfile;
  dynamic tag;

  ChallengeData({
    this.id,
    this.title,
    this.description,
    this.challengeDetails,
    this.startDate,
    this.endDate,
    this.goals,
    this.image,
    this.totalParticipants,
    this.distancePerDay,
    this.rewardTypes,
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
    this.userProfile,
    this.tag,
  });

  ChallengeData.fromJson(Map<String, dynamic> json) {
    id = json['_id'] ?? json['id'];
    title = json['title'];
    description = json['description'];
    challengeDetails = json['challengeDetails'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    if (json['goals'] != null) {
      goals = <Goal>[];
      json['goals'].forEach((v) {
        goals!.add(Goal.fromJson(v));
      });
    }
    image = json['image'];
    totalParticipants = json['totalParticipants'];
    distancePerDay = json['distancePerDay'];
    rewardTypes = json['rewardTypes'] != null ? List<String>.from(json['rewardTypes']) : null;
    sleepHoursPerDay = json['sleepHoursPerDay'];
    stepsPerDay = json['stepsPerDay'];
    totalDistance = json['totalDistance'];
    totalSleepHours = json['totalSleepHours'];
    totalSteps = json['totalSteps'];
    status = json['status'];
    if (json['rewards'] != null) {
      rewards = <Reward>[];
      json['rewards'].forEach((v) {
        rewards!.add(Reward.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    challengeImage = json['challengeImage'];
    baseUrl = json['baseUrl'];
    if (json['userProfile'] != null) {
      userProfile = [];
      json['userProfile'].forEach((v) {
        if (v != null) {
          userProfile!.add(UserProfile.fromJson(v));
        }
      });
    }
    tag = json['tag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['challengeDetails'] = challengeDetails;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    if (goals != null) {
      data['goals'] = goals!.map((v) => v.toJson()).toList();
    }
    data['image'] = image;
    data['totalParticipants'] = totalParticipants;
    data['distancePerDay'] = distancePerDay;
    data['rewardTypes'] = rewardTypes;
    data['sleepHoursPerDay'] = sleepHoursPerDay;
    data['stepsPerDay'] = stepsPerDay;
    data['totalDistance'] = totalDistance;
    data['totalSleepHours'] = totalSleepHours;
    data['totalSteps'] = totalSteps;
    data['status'] = status;
    if (rewards != null) {
      data['rewards'] = rewards!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['challengeImage'] = challengeImage;
    data['baseUrl'] = baseUrl;
    if (userProfile != null) {
      data['userProfile'] = userProfile!.map((v) => v.toJson()).toList();
    }
    data['tag'] = tag;
    return data;
  }
}

class Goal {
  String? goal;
  String? goalType;
  int? target;
  String? id;

  Goal({this.goal, this.goalType, this.target, this.id});

  Goal.fromJson(Map<String, dynamic> json) {
    goal = json['goal'];
    goalType = json['goalType'];
    target = json['target'];
    id = json['_id'] ?? json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['goal'] = goal;
    data['goalType'] = goalType;
    data['target'] = target;
    data['_id'] = id;
    return data;
  }
}

class Reward {
  String? badgeImage;
  String? badgeTitle;
  String? badgeId;
  dynamic coins;
  String? discountOnProduct;
  dynamic discountPercentage;
  dynamic rewardCriteria;
  String? voucherLink;
  String? goalId;
  String? rewardType;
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
    this.id,
  });

  Reward.fromJson(Map<String, dynamic> json) {
    badgeImage = json['badgeImage'];
    badgeTitle = json['badgeTitle'];
    badgeId = json['badgeId'];
    coins = json['coins'];
    discountOnProduct = json['discountOnProduct'];
    discountPercentage = json['discountPercentage'];
    rewardCriteria = json['rewardCriteria'];
    voucherLink = json['voucherLink'];
    goalId = json['goalId'];
    rewardType = json['rewardType'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['badgeImage'] = badgeImage;
    data['badgeTitle'] = badgeTitle;
    data['badgeId'] = badgeId;
    data['coins'] = coins;
    data['discountOnProduct'] = discountOnProduct;
    data['discountPercentage'] = discountPercentage;
    data['rewardCriteria'] = rewardCriteria;
    data['voucherLink'] = voucherLink;
    data['goalId'] = goalId;
    data['rewardType'] = rewardType;
    data['_id'] = id;
    return data;
  }
}


class UserProfile {
  String? sId;
  String? name;
  String? email;
  dynamic otp;
  dynamic otpExpiry;
  bool? isEmailVerified;
  String? countryCode;
  dynamic phoneNumber;
  bool? isDeleted;
  bool? isOnline;
  bool? isDeactivated;
  bool? isNotificationsEnabled;
  String? lastLogin;
  String? createdAt;
  String? updatedAt;
  dynamic iV;
  String? profilePic;
  bool? isDeletedByAdmin;
  String? profilePicture;
  String? id;

  UserProfile(
      {this.sId,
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
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.profilePic,
        this.isDeletedByAdmin,
        this.profilePicture,
        this.id});

  UserProfile.fromJson(Map<String, dynamic> json) {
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
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    profilePic = json['profilePic'];
    isDeletedByAdmin = json['isDeletedByAdmin'];
    profilePicture = json['profilePicture'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['profilePic'] = profilePic;
    data['isDeletedByAdmin'] = isDeletedByAdmin;
    data['profilePicture'] = profilePicture;
    data['id'] = id;
    return data;
  }
}

