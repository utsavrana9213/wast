class CreateSupportModel {
  bool? success;
  int? status;
  String? message;
  Data? data;

  CreateSupportModel({this.success, this.status, this.message, this.data});

  CreateSupportModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? userId;
  String? type;
  String? status;
  String? title;
  String? description;
  String? sId;
  String? createdAt;
  String? updatedAt;
  String? attachmentsUrl;
  String? id;

  Data(
      {this.userId,
        this.type,
        this.status,
        this.title,
        this.description,
        this.sId,
        this.createdAt,
        this.updatedAt,
        this.attachmentsUrl,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    type = json['type'];
    status = json['status'];
    title = json['title'];
    description = json['description'];
    sId = json['_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    attachmentsUrl = json['attachmentsUrl'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['type'] = this.type;
    data['status'] = this.status;
    data['title'] = this.title;
    data['description'] = this.description;
    data['_id'] = this.sId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['attachmentsUrl'] = this.attachmentsUrl;
    data['id'] = this.id;
    return data;
  }
}
