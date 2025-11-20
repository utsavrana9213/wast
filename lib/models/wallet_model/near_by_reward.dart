// class NearByReward {
//   bool? success;
//   int? status;
//   String? message;
//   List<RewardItem>? data;
//
//   NearByReward({this.success, this.status, this.message, this.data});
//
//   NearByReward.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = List<RewardItem>.from(json['data'].map((v) => RewardItem.fromJson(v)));
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'success': success,
//       'status': status,
//       'message': message,
//       'data': data?.map((v) => v.toJson()).toList(),
//     };
//   }
// }
//
// class RewardItem {
//   String? sId;
//   String? name;
//   String? image;
//   String? description;
//   String? badgeId;
//   String? badgeTitle;
//   String? badgeImage;
//   int? coins;
//   String? type;
//   int? discountAmmount;
//   List<String>? discountBrands;
//   String? discountexpieryDate;
//   String? issuedAt;
//   List<Location>? locations;
//
//   RewardItem({
//     this.sId,
//     this.name,
//     this.image,
//     this.description,
//     this.badgeId,
//     this.badgeTitle,
//     this.badgeImage,
//     this.coins,
//     this.type,
//     this.discountAmmount,
//     this.discountBrands,
//     this.discountexpieryDate,
//     this.issuedAt,
//     this.locations,
//   });
//
//   RewardItem.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     image = json['image'];
//     description = json['description'];
//     badgeId = json['badgeId'];
//     badgeTitle = json['badgeTitle'];
//     badgeImage = json['badgeImage'];
//     coins = json['coins'];
//     type = json['type'];
//     discountAmmount = json['discountAmmount'];
//     discountBrands = json['discountBrands'] != null
//         ? List<String>.from(json['discountBrands'])
//         : [];
//     discountexpieryDate = json['discountexpieryDate'];
//     issuedAt = json['issuedAt'];
//     if (json['locations'] != null) {
//       locations = List<Location>.from(
//           json['locations'].map((x) => Location.fromJson(x)));
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       '_id': sId,
//       'name': name,
//       'image': image,
//       'description': description,
//       'badgeId': badgeId,
//       'badgeTitle': badgeTitle,
//       'badgeImage': badgeImage,
//       'coins': coins,
//       'type': type,
//       'discountAmmount': discountAmmount,
//       'discountBrands': discountBrands,
//       'discountexpieryDate': discountexpieryDate,
//       'issuedAt': issuedAt,
//       'locations': locations?.map((x) => x.toJson()).toList(),
//     };
//   }
// }
//
// class Location {
//   String? place;
//   double? lat;
//   double? long;
//   double? distanceInMeters;
//   double? distanceInKm;
//
//   Location({
//     this.place,
//     this.lat,
//     this.long,
//     this.distanceInMeters,
//     this.distanceInKm,
//   });
//
//   Location.fromJson(Map<String, dynamic> json) {
//     place = json['place'];
//     lat = json['lat']?.toDouble();
//     long = json['long']?.toDouble();
//     distanceInMeters = json['distanceInMeters']?.toDouble();
//     distanceInKm = json['distanceInKm']?.toDouble();
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'place': place,
//       'lat': lat,
//       'long': long,
//       'distanceInMeters': distanceInMeters,
//       'distanceInKm': distanceInKm,
//     };
//   }
// }




class NearByReward {
  bool? success;
  int? status;
  String? message;
  // Backward compatibility: older API returned List directly in data
  List<RewardItem>? data; 
  // New API shape
  List<RewardItem>? allRewards;
  List<BrandMeta>? meta;

  NearByReward({this.success, this.status, this.message, this.data, this.allRewards, this.meta});

  NearByReward.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    final dynamic dataNode = json['data'];
    if (dataNode == null) {
      data = null;
      allRewards = null;
      meta = null;
    } else if (dataNode is List) {
      // Legacy: data is a list of rewards
      data = <RewardItem>[];
      for (final v in dataNode) {
        data!.add(RewardItem.fromJson(v));
      }
      // Mirror into allRewards for unified access
      allRewards = data;
    } else if (dataNode is Map<String, dynamic>) {
      // New: data has { allRewards, meta }
      final ar = dataNode['allRewards'];
      if (ar is List) {
        allRewards = <RewardItem>[];
        for (final v in ar) {
          allRewards!.add(RewardItem.fromJson(v));
        }
      }
      final m = dataNode['meta'];
      if (m is List) {
        meta = <BrandMeta>[];
        for (final v in m) {
          meta!.add(BrandMeta.fromJson(v));
        }
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (allRewards != null || meta != null) {
      data['data'] = {
        if (allRewards != null) 'allRewards': allRewards!.map((e) => e.toJson()).toList(),
        if (meta != null) 'meta': meta!.map((e) => e.toJson()).toList(),
      };
    } else if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  // Convenience: unified accessor for rewards list
  List<RewardItem> get rewardsList => allRewards ?? data ?? <RewardItem>[];
}

class RewardItem {
  String? sId;
  String? name;
  dynamic badgeId;
  String? badgeTitle;
  String? badgeImage;
  int? coins;
  String? type;
  String? image;
  String? description;
  int? discountAmmount;
  List<DiscountBrands>? discountBrands;
  dynamic discountexpieryDate;
  String? issuedAt;
  List<Location>? locations;

  RewardItem(
      {this.sId,
        this.name,
        this.badgeId,
        this.badgeTitle,
        this.badgeImage,
        this.coins,
        this.type,
        this.image,
        this.description,
        this.discountAmmount,
        this.discountBrands,
        this.discountexpieryDate,
        this.issuedAt,
        this.locations});

  RewardItem.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    badgeId = json['badgeId'];
    badgeTitle = json['badgeTitle'];
    badgeImage = json['badgeImage'];
    coins = json['coins'];
    type = json['type'];
    image = json['image'];
    description = json['description'];
    discountAmmount = json['discountAmmount'];
    if (json['discountBrands'] != null) {
      discountBrands = <DiscountBrands>[];
      json['discountBrands'].forEach((v) {
        discountBrands!.add(DiscountBrands.fromJson(v));
      });
    }
    discountexpieryDate = json['discountexpieryDate'];
    issuedAt = json['issuedAt'];
    if (json['locations'] != null) {
      locations = <Location>[];
      json['locations'].forEach((v) {
        locations!.add(Location.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['badgeId'] = badgeId;
    data['badgeTitle'] = badgeTitle;
    data['badgeImage'] = badgeImage;
    data['coins'] = coins;
    data['type'] = type;
    data['image'] = image;
    data['description'] = description;
    data['discountAmmount'] = discountAmmount;
    if (discountBrands != null) {
      data['discountBrands'] =
          discountBrands!.map((v) => v.toJson()).toList();
    }
    data['discountexpieryDate'] = discountexpieryDate;
    data['issuedAt'] = issuedAt;
    if (locations != null) {
      data['locations'] = locations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DiscountBrands {
  String? label;
  String? value;
  String? region;
  String? image; // Brand logo/thumbnail URL

  DiscountBrands({this.label, this.value, this.region, this.image});

  DiscountBrands.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    value = json['value'];
    region = json['region'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['label'] = label;
    data['value'] = value;
    data['region'] = region;
    data['image'] = image;
    return data;
  }
}

class BrandMeta {
  String? brandName;
  String? brandImage;

  BrandMeta({this.brandName, this.brandImage});

  BrandMeta.fromJson(Map<String, dynamic> json) {
    brandName = json['brandName'];
    brandImage = json['brandImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['brandName'] = brandName;
    data['brandImage'] = brandImage;
    return data;
  }
}

class Location {
  String? place;
  double? lat;
  double? long;
  double? distanceInMeters;
  double? distanceInKm;

  Location(
      {this.place,
        this.lat,
        this.long,
        this.distanceInMeters,
        this.distanceInKm});

  Location.fromJson(Map<String, dynamic> json) {
    place = json['place'];
    lat = (json['lat'] as num?)?.toDouble();
    long = (json['long'] as num?)?.toDouble();
    distanceInMeters = (json['distanceInMeters'] as num?)?.toDouble();
    distanceInKm = (json['distanceInKm'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['place'] = place;
    data['lat'] = lat;
    data['long'] = long;
    data['distanceInMeters'] = distanceInMeters;
    data['distanceInKm'] = distanceInKm;
    return data;
  }
}

