class BarCharModel {
  bool? success;
  dynamic status;
  dynamic message;
  List<BarCharData>? data;

  BarCharModel({this.success, this.status, this.message, this.data});

  BarCharModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BarCharData>[];
      json['data'].forEach((v) {
        data!.add(new BarCharData.fromJson(v));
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

class BarCharData {
  dynamic date;
  dynamic distanceKm;
  dynamic calories;
  dynamic sId;
  dynamic steps;

  BarCharData({this.date, this.distanceKm, this.calories, this.sId, this.steps});

  BarCharData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    distanceKm = json['distanceKm'];
    calories = json['calories'];
    sId = json['_id'];
    steps = json['steps'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['distanceKm'] = distanceKm;
    data['calories'] = calories;
    data['_id'] = sId;
    data['steps'] = steps;
    return data;
  }
}
