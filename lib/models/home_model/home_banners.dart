class HomeBanners {
  HomeBanners({
    required this.success,
    required this.status,
    required this.message,
    required this.data,
  });

  final bool? success;
  final int? status;
  final String? message;
  final List<Datum> data;

  factory HomeBanners.fromJson(Map<String, dynamic> json){
    return HomeBanners(
      success: json["success"],
      status: json["status"],
      message: json["message"],
      data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "status": status,
    "message": message,
    "data": data.map((x) => x?.toJson()).toList(),
  };

}

class Datum {
  Datum({
    required this.id,
    required this.title,
    required this.description,
    required this.placement,
    required this.media,
    required this.cta,
    required this.ctaType,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
  });

  final String? id;
  final String? title;
  final String? description;
  final String? placement;
  final List<Media> media;
  final String? cta;
  final String? ctaType;
  final bool? active;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory Datum.fromJson(Map<String, dynamic> json){
    return Datum(
      id: json["_id"],
      title: json["title"],
      description: json["description"],
      placement: json["placement"],
      media: json["media"] == null ? [] : List<Media>.from(json["media"]!.map((x) => Media.fromJson(x))),
      cta: json["cta"],
      ctaType: json["cta_type"],
      active: json["active"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "placement": placement,
    "media": media.map((x) => x?.toJson()).toList(),
    "cta": cta,
    "cta_type": ctaType,
    "active": active,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };

}

class Media {
  Media({
    required this.url,
    required this.type,
    required this.mimeType,
  });

  final String? url;
  final String? type;
  final String? mimeType;

  factory Media.fromJson(Map<String, dynamic> json){
    return Media(
      url: json["url"],
      type: json["type"],
      mimeType: json["mimeType"],
    );
  }

  Map<String, dynamic> toJson() => {
    "url": url,
    "type": type,
    "mimeType": mimeType,
  };

}
