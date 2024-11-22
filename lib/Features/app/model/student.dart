
import 'class.dart';

class Student {
  int? id;
  String? name;
  dynamic image;
  String? username;
  bool? status;
  String? phone;
  int? schoolClassId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  SchoolClass? schoolClass;

  Student({this.id, this.name, this.image, this.username, this.status, this.phone, this.schoolClassId, this.deletedAt, this.createdAt, this.updatedAt, this.schoolClass});

  Student.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["name"] is String) {
      name = json["name"];
    }
    image = json["image"];
    if(json["username"] is String) {
      username = json["username"];
    }
    if(json["status"] is bool) {
      status = json["status"];
    }
    if(json["phone"] is String) {
      phone = json["phone"];
    }
    if(json["school_class_id"] is int) {
      schoolClassId = json["school_class_id"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if(json["class"] is Map) {
      schoolClass = json["class"] == null ? null : SchoolClass.fromJson(json["class"]);
    }
  }

  static List<Student> fromList(List<Map<String, dynamic>> list) {
    return list.map(Student.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["image"] = image;
    data["username"] = username;
    data["status"] = status;
    data["phone"] = phone;
    data["school_class_id"] = schoolClassId;
    data["deleted_at"] = deletedAt;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    if(schoolClass != null) {
      data["class"] = schoolClass?.toJson();
    }
    return data;
  }
}