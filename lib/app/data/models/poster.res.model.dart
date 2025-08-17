class Poster {
  bool? success;
  List<PosterData>? data;

  Poster({this.success, this.data});

  Poster.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <PosterData>[];
      json['data'].forEach((v) {
        data!.add(new PosterData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PosterData {
  int? id;
  String? title;
  int? isActive;
  String? image;
  String? createdAt;
  String? updatedAt;

  PosterData(
      {this.id,
        this.title,
        this.isActive,
        this.image,
        this.createdAt,
        this.updatedAt});

  PosterData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    isActive = json['is_active'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['is_active'] = this.isActive;
    data['image'] = this.image;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
