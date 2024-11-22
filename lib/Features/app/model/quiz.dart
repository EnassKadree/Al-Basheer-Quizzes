class Quiz {
  int? id;
  int? order;
  int? unitId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Quiz({this.id, this.order, this.unitId, this.deletedAt, this.createdAt, this.updatedAt});

  Quiz.fromJson(Map<String, dynamic> json) {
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
  }

  static List<Quiz> fromList(List<Map<String, dynamic>> list) {
    return list.map(Quiz.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["order"] = order;
    _data["unit_id"] = unitId;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}