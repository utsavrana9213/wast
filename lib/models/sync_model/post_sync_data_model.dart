
class PostSyncDataModel {
  final bool? success;
  final int? status;
  final String? message;
  final HealthData? data;

  PostSyncDataModel({
    this.success,
    this.status,
    this.message,
    this.data,
  });

  factory PostSyncDataModel.fromJson(Map<String, dynamic> json) {
    return PostSyncDataModel(
      success: json['success'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? HealthData.fromJson(json['data']) : null,
    );
  }
}

class HealthData {
  final String? id;
  final String? userId;
  final String? source;
  final List<dynamic>? records;
  final String? createdAt;
  final String? updatedAt;
  final int? v;
  final List<HealthRecord>? recordsData;

  HealthData({
    this.id,
    this.userId,
    this.source,
    this.records,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.recordsData,
  });

  factory HealthData.fromJson(Map<String, dynamic> json) {
    return HealthData(
      id: json['_id'],
      userId: json['userId'],
      source: json['source'],
      records: json['records'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
      recordsData: (json['data'] as List?)?.map((e) => HealthRecord.fromJson(e)).toList(),
    );
  }
}

class HealthRecord {
  final DateRange? date;
  final Source? source;
  final String? uuid;
  final HealthValue? value;
  final String? type;
  final String? unit;
  final String? recordingMethod;
  final String? id;

  HealthRecord({
    this.date,
    this.source,
    this.uuid,
    this.value,
    this.type,
    this.unit,
    this.recordingMethod,
    this.id,
  });

  factory HealthRecord.fromJson(Map<String, dynamic> json) {
    return HealthRecord(
      date: json['date'] != null ? DateRange.fromJson(json['date']) : null,
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
      uuid: json['uuid'],
      value: json['value'] != null ? HealthValue.fromJson(json['value']) : null,
      type: json['type'],
      unit: json['unit'],
      recordingMethod: json['recordingMethod'],
      id: json['_id'],
    );
  }
}

class DateRange {
  final String? from;
  final String? to;

  DateRange({this.from, this.to});

  factory DateRange.fromJson(Map<String, dynamic> json) {
    return DateRange(
      from: json['from'],
      to: json['to'],
    );
  }
}

class Source {
  final String? platform;
  final String? deviceId;
  final String? name;

  Source({this.platform, this.deviceId, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      platform: json['platform'],
      deviceId: json['deviceId'],
      name: json['name'],
    );
  }
}

class HealthValue {
  final String? type;
  final num? numericValue;

  HealthValue({this.type, this.numericValue});

  factory HealthValue.fromJson(Map<String, dynamic> json) {
    return HealthValue(
      type: json['__type'],
      numericValue: json['numericValue'],
    );
  }
}

// // Example usage
// void main() {
//   String jsonResponse = '{"success": true, "status": 200, "message": "Sync successful", "data": {"_id": "67d16a6bf75b002d3e2d9c36", "userId": "67d1330c53320b9ac53ee101", "source": "google_fit", "records": [], "createdAt": "2025-03-12T11:05:15.052Z", "updatedAt": "2025-03-17T05:13:32.915Z", "__v": 0, "data": [{"date": {"from": "2025-03-11T10:52:41.470Z", "to": "2025-03-11T11:12:41.470Z"}, "source": {"platform": "googleHealthConnect", "deviceId": "unknown", "name": "cachet.plugins.example_app"}, "uuid": "4f34c16f-c19d-49a7-b19a-472d60b7d947", "value": {"__type": "NumericHealthValue", "numericValue": 90}, "type": "STEPS", "unit": "COUNT", "recordingMethod": "manual", "_id": "67d7af7c14eb1dc105bd9bac"}]}}';
//
//   PostSyncDataModel response = PostSyncDataModel.fromJson(json.decode(jsonResponse));
//   print(response.message);
// }


class PostSyncModel {
  bool? success;
  int? status;
  String? message;
  PostSyncData? data;

  PostSyncModel({this.success, this.status, this.message, this.data});

  PostSyncModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? PostSyncData.fromJson(json['data']) : null;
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

class PostSyncData {
  PostSyncData? data;
  String? sId;
  String? userId;
  String? source;
  String? lastSyncedAt;
  String? createdAt;
  String? updatedAt;
  int? iV;

  PostSyncData(
      {this.data,
        this.sId,
        this.userId,
        this.source,
        this.lastSyncedAt,
        this.createdAt,
        this.updatedAt,
        this.iV});

  PostSyncData.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? PostSyncData.fromJson(json['data']) : null;
    sId = json['_id'];
    userId = json['userId'];
    source = json['source'];
    lastSyncedAt = json['lastSyncedAt'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['_id'] = sId;
    data['userId'] = userId;
    data['source'] = source;
    data['lastSyncedAt'] = lastSyncedAt;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class Data {
  List<Steps>? steps;
  List<Sleep>? sleep;
  List<Distance>? distance;

  Data({this.steps, this.sleep, this.distance});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['steps'] != null) {
      steps = <Steps>[];
      json['steps'].forEach((v) {
        steps!.add(Steps.fromJson(v));
      });
    }
    if (json['sleep'] != null) {
      sleep = <Sleep>[];
      json['sleep'].forEach((v) {
        sleep!.add(Sleep.fromJson(v));
      });
    }
    if (json['distance'] != null) {
      distance = <Distance>[];
      json['distance'].forEach((v) {
        distance!.add(Distance.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (steps != null) {
      data['steps'] = steps!.map((v) => v.toJson()).toList();
    }
    if (sleep != null) {
      data['sleep'] = sleep!.map((v) => v.toJson()).toList();
    }
    if (distance != null) {
      data['distance'] = distance!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Steps {
  String? date;
  int? steps;
  String? sId;

  Steps({this.date, this.steps, this.sId});

  Steps.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    steps = json['steps'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['steps'] = steps;
    data['_id'] = sId;
    return data;
  }
}

class Sleep {
  String? date;
  double? sleepHours;
  String? sId;

  Sleep({this.date, this.sleepHours, this.sId});

  Sleep.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    sleepHours = json['sleepHours'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['sleepHours'] = sleepHours;
    data['_id'] = sId;
    return data;
  }
}

class Distance {
  String? date;
  int? distanceKm;
  String? sId;

  Distance({this.date, this.distanceKm, this.sId});

  Distance.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    distanceKm = json['distanceKm'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['distanceKm'] = distanceKm;
    data['_id'] = sId;
    return data;
  }
}
