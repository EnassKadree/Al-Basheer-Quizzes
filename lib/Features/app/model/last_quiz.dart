import 'unit.dart';

class LastQuiz {
  int? id;
  int? order;
  int? unitId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  Unit? unit;

  LastQuiz({this.id, this.order, this.unitId, this.deletedAt, this.createdAt, this.updatedAt, this.unit});

  LastQuiz.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["order"] is int) {
      order = json["order"];
    }
    if(json["unit_id"] is int) {
      unitId = json["unit_id"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if(json["unit"] is Map) {
      unit = json["unit"] == null ? null : Unit.fromJson(json["unit"]);
    }
  }

  static List<LastQuiz> fromList(List<Map<String, dynamic>> list) {
    return list.map(LastQuiz.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["order"] = order;
    _data["unit_id"] = unitId;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if(unit != null) {
      _data["unit"] = unit?.toJson();
    }
    return _data;
  }
}