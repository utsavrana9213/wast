// class HealthFilterModel {
//   bool? success;
//   int? status;
//   String? message;
//   List<Data>? data;
//
//   HealthFilterModel({this.success, this.status, this.message, this.data});
//
//   HealthFilterModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Data {
//   String? date;
//   int? steps;
//   String? sId;
//   String? type;
//   double? distanceKm;
//   int? sleepHours;
//
//   Data(
//       {this.date,
//         this.steps,
//         this.sId,
//         this.type,
//         this.distanceKm,
//         this.sleepHours});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     date = json['date'];
//     steps = json['steps'];
//     sId = json['_id'];
//     type = json['type'];
//     distanceKm = json['distanceKm'];
//     sleepHours = json['sleepHours'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['date'] = this.date;
//     data['steps'] = this.steps;
//     data['_id'] = this.sId;
//     data['type'] = this.type;
//     data['distanceKm'] = this.distanceKm;
//     data['sleepHours'] = this.sleepHours;
//     return data;
//   }
// }



class HealthFilterModel {
  bool? success;
  dynamic status;
  String? message;
  List<Data>? data;

  HealthFilterModel({this.success, this.status, this.message, this.data});

  HealthFilterModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
  dynamic date;
  dynamic steps;
  dynamic sId;
  dynamic type;
  dynamic distanceKm;
  // dynamic sleepHours;
  dynamic kal;

  Data(
      {this.date,
        this.steps,
        this.sId,
        this.type,
        this.distanceKm,
        // this.sleepHours,
        this.kal});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    steps = json['steps'];
    sId = json['_id'];
    type = json['type'];
    distanceKm = json['distanceKm'];
    // sleepHours = json['sleepHours'];
    kal = json['kal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['steps'] = steps;
    data['_id'] = sId;
    data['type'] = type;
    data['distanceKm'] = distanceKm;
    // data['sleepHours'] = sleepHours;
    data['kal'] = kal;
    return data;
  }
}
