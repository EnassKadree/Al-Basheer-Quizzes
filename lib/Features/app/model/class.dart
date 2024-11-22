class SchoolClass {
  int? id;
  String? name;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  SchoolClass({this.id, this.name, this.deletedAt, this.createdAt, this.updatedAt});

  SchoolClass.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["name"] is String) {
      name = json["name"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
  }

  static List<SchoolClass> fromList(List<Map<String, dynamic>> list) {
    return list.map(SchoolClass.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["deleted_at"] = deletedAt;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    return data;
  }
}