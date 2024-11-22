
class Exam {
  int? id;
  String? subjectName;
  String? unitName;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Exam({this.id, this.subjectName, this.unitName,  this.deletedAt, this.createdAt, this.updatedAt});

  Exam.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["subject_name"] is String) {
      subjectName = json["subject_name"];
    }
    if(json["unit_name"] is String) {
      unitName = json["unit_name"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
  }

  static List<Exam> fromList(List<Map<String, dynamic>> list) {
    return list.map(Exam.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["subject_name"] = subjectName;
    _data["unit_name"] = unitName;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}