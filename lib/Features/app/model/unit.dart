import 'subject.dart';

class Unit {
  int? id;
  String? name;
  int? order;
  int? subjectId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  Subject? subject;

  Unit({this.id, this.name, this.order, this.subjectId, this.deletedAt, this.createdAt, this.updatedAt, this.subject});

  Unit.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["name"] is String) {
      name = json["name"];
    }
    if(json["order"] is int) {
      order = json["order"];
    }
    if(json["subject_id"] is int) {
      subjectId = json["subject_id"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if(json["subject"] is Map) {
      subject = json["subject"] == null ? null : Subject.fromJson(json["subject"]);
    }
  }

  static List<Unit> fromList(List<Map<String, dynamic>> list) {
    return list.map(Unit.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["order"] = order;
    _data["subject_id"] = subjectId;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if(subject != null) {
      _data["subject"] = subject?.toJson();
    }
    return _data;
  }
}