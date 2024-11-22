import 'student.dart';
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data["token"] = token;
    if(student != null) {
      data["student"] = student?.toJson();
    }
    return data;
  }
}
