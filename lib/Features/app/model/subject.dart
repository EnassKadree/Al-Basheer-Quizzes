
class Subject {
  int? id;
  String? name;
  String? image;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Subject({this.id, this.name, this.image, this.deletedAt, this.createdAt, this.updatedAt});

  Subject.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["name"] is String) {
      name = json["name"];
    }
    if(json["image"] is String){
      image = json["image"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
  }

  static List<Subject> fromList(List<Map<String, dynamic>> list) {
    return list.map(Subject.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["image"] = image;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}