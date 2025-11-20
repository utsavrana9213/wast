class GetChallengeDetailsModel {
  bool? success;
  int? status;
  String? message;
  ChallengeData? data;
  // List<ChallengeData>? data;


  GetChallengeDetailsModel(
      {this.success, this.status, this.message, this.data});

  GetChallengeDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? ChallengeData.fromJson(json['data']) : null;
    // if (json['data'] != null) {
    //   data = <ChallengeData>[];
    //   json['data'].forEach((v) {
    //     data!.add(ChallengeData.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    // if (this.data != null) {
    //   data['data'] = this.data!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}


class ChallengeData {
  dynamic sId;
  dynamic title;
  dynamic description;
  dynamic challengeDetails;
  dynamic startDate;
  dynamic endDate;
  List<Goals>? goals;
  dynamic image;
  dynamic totalParticipants;
  dynamic distancePerDay;
  List<String>? rewardTypes;
  dynamic sleepHoursPerDay;
  dynamic stepsPerDay;
  dynamic totalDistance;
  dynamic totalSleepHours;
  dynamic totalSteps;
  dynamic status;
  List<Rewards>? rewards;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic challengeImage;
  dynamic baseUrl;
  // dynamic id;

  ChallengeData(
      {this.sId,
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
        this.baseUrl
        // this.id
      });

  ChallengeData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    challengeDetails = json['challengeDetails'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    if (json['goals'] != null) {
      goals = <Goals>[];
      json['goals'].forEach((v) {
        goals!.add(Goals.fromJson(v));
      });
    }
    image = json['image'];
    totalParticipants = json['totalParticipants'];
    distancePerDay = json['distancePerDay'];
    rewardTypes = json['rewardTypes'].cast<String>();
    sleepHoursPerDay = json['sleepHoursPerDay'];
    stepsPerDay = json['stepsPerDay'];
    totalDistance = json['totalDistance'];
    totalSleepHours = json['totalSleepHours'];
    totalSteps = json['totalSteps'];
    status = json['status'];
    if (json['rewards'] != null) {
      rewards = <Rewards>[];
      json['rewards'].forEach((v) {
        rewards!.add(Rewards.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    challengeImage = json['challengeImage'];
    baseUrl = json['baseUrl'];
    // id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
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
    // data['id'] = id;
    return data;
  }
}

class Goals {
  dynamic goal;
  dynamic goalType;
  dynamic target;
  dynamic sId;

  Goals({this.goal, this.goalType, this.target, this.sId});

  Goals.fromJson(Map<String, dynamic> json) {
    goal = json['goal'];
    goalType = json['goalType'];
    target = json['target'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['goal'] = goal;
    data['goalType'] = goalType;
    data['target'] = target;
    data['_id'] = sId;
    return data;
  }
}

class Rewards {
  dynamic badgeImage;
  dynamic badgeTitle;
  dynamic badgeId;
  dynamic coins;
  dynamic discountOnProduct;
  dynamic discountPercentage;
  dynamic discountAmmount;
  dynamic rewardCriteria;
  dynamic voucherLink;
  dynamic isManuallyCreated;
  dynamic goalId;
  dynamic rewardType;
  dynamic sId;

  Rewards(
      {this.badgeImage,
        this.badgeTitle,
        this.badgeId,
        this.coins,
        this.discountOnProduct,
        this.discountPercentage,
        this.discountAmmount,
        this.rewardCriteria,
        this.isManuallyCreated,
        this.voucherLink,
        this.goalId,
        this.rewardType,
        this.sId});

  Rewards.fromJson(Map<String, dynamic> json) {
    badgeImage = json['badgeImage'];
    badgeTitle = json['badgeTitle'];
    badgeId = json['badgeId'];
    coins = json['coins'];
    discountOnProduct = json['discountOnProduct'];
    discountPercentage = json['discountPercentage'];
    discountAmmount = json['discountAmmount'];
    rewardCriteria = json['rewardCriteria'];
    voucherLink = json['voucherLink'];
    isManuallyCreated = json['isManuallyCreated'];
    goalId = json['goalId'];
    rewardType = json['rewardType'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['badgeImage'] = badgeImage;
    data['badgeTitle'] = badgeTitle;
    data['badgeId'] = badgeId;
    data['coins'] = coins;
    data['discountOnProduct'] = discountOnProduct;
    data['discountPercentage'] = discountPercentage;
    data['discountAmmount'] = discountAmmount;
    data['rewardCriteria'] = rewardCriteria;
    data['voucherLink'] = voucherLink;
    data['isManuallyCreated'] = isManuallyCreated;
    data['goalId'] = goalId;
    data['rewardType'] = rewardType;
    data['_id'] = sId;
    return data;
  }
}

