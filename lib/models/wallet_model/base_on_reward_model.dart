class BasedOnRewardTypeModel {
  bool? success;
  dynamic status;
  dynamic message;
  List<BasedOnRewardData>? data;

  BasedOnRewardTypeModel({this.success, this.status, this.message, this.data});

  BasedOnRewardTypeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BasedOnRewardData>[];
      json['data'].forEach((v) {
        data!.add(BasedOnRewardData.fromJson(v));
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

class BasedOnRewardData {
  dynamic sId;
  dynamic title;
  dynamic description;
  dynamic challengeDetails;
  dynamic startDate;
  dynamic endDate;
  dynamic goal;
  dynamic goalType;
  dynamic image;
  dynamic totalParticipants;
  dynamic distancePerDay;
  dynamic rewardType;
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
  dynamic id;
  List<dynamic>? userProfile;

  BasedOnRewardData(
      {this.sId,
        this.title,
        this.description,
        this.challengeDetails,
        this.startDate,
        this.endDate,
        this.goal,
        this.goalType,
        this.image,
        this.totalParticipants,
        this.distancePerDay,
        this.rewardType,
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
        this.id,
        this.userProfile});

  BasedOnRewardData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    challengeDetails = json['challengeDetails'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    goal = json['goal'];
    goalType = json['goalType'];
    image = json['image'];
    totalParticipants = json['totalParticipants'];
    distancePerDay = json['distancePerDay'];
    rewardType = json['rewardType'];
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
    id = json['id'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    data['description'] = description;
    data['challengeDetails'] = challengeDetails;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['goal'] = goal;
    data['goalType'] = goalType;
    data['image'] = image;
    data['totalParticipants'] = totalParticipants;
    data['distancePerDay'] = distancePerDay;
    data['rewardType'] = rewardType;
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
    data['id'] = id;
    return data;
  }
}

class Rewards {
  dynamic badgeImage;
  dynamic badgeTitle;
  dynamic coins;
  dynamic discountOnProduct;
  dynamic discountPercentage;
  dynamic rewardCriteria;
  dynamic voucherLink;
  dynamic sId;

  Rewards(
      {this.badgeImage,
        this.badgeTitle,
        this.coins,
        this.discountOnProduct,
        this.discountPercentage,
        this.rewardCriteria,
        this.voucherLink,
        this.sId});

  Rewards.fromJson(Map<String, dynamic> json) {
    badgeImage = json['badgeImage'];
    badgeTitle = json['badgeTitle'];
    coins = json['coins'];
    discountOnProduct = json['discountOnProduct'];
    discountPercentage = json['discountPercentage'];
    rewardCriteria = json['rewardCriteria'];
    voucherLink = json['voucherLink'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['badgeImage'] = badgeImage;
    data['badgeTitle'] = badgeTitle;
    data['coins'] = coins;
    data['discountOnProduct'] = discountOnProduct;
    data['discountPercentage'] = discountPercentage;
    data['rewardCriteria'] = rewardCriteria;
    data['voucherLink'] = voucherLink;
    data['_id'] = sId;
    return data;
  }
}
