class User {
  String? token;
  Student? student;

  User({this.token, this.student});

  User.fromJson(Map<String, dynamic> json) {
    if(json["token"] is String) {
      token = json["token"];
    }
    if(json["student"] is Map) {
      student = json["student"] == null ? null : Student.fromJson(json["student"]);
    }
  }

  static List<User> fromList(List<Map<String, dynamic>> list) {
    return list.map(User.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["token"] = token;
    if(student != null) {
      _data["student"] = student?.toJson();
    }
    return _data;
  }
}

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

  Student({this.id, this.name, this.image, this.username, this.status, this.phone, this.schoolClassId, this.deletedAt, this.createdAt, this.updatedAt});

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
  }

  static List<Student> fromList(List<Map<String, dynamic>> list) {
    return list.map(Student.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["image"] = image;
    _data["username"] = username;
    _data["status"] = status;
    _data["phone"] = phone;
    _data["school_class_id"] = schoolClassId;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}