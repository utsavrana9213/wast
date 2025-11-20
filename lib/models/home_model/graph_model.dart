class GraphModel {
  bool? success;
  dynamic status;
  dynamic message;
  List<GraphData>? data;

  GraphModel({this.success, this.status, this.message, this.data});

  GraphModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GraphData>[];
      json['data'].forEach((v) {
        data!.add(new GraphData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GraphData {
  String? date;
  dynamic distanceKm;
  dynamic calories;
  String? sId;
  dynamic steps;

  GraphData({this.date, this.distanceKm, this.sId, this.steps});

  GraphData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    distanceKm = json['distanceKm'];
    calories = json['calories'];
    sId = json['_id'];
    steps = json['steps'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['distanceKm'] = this.distanceKm;
    data['calories'] = this.calories;
    data['_id'] = this.sId;
    data['steps'] = this.steps;
    return data;
  }
}
