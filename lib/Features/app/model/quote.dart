
class Quote {
  int? id;
  String? content;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Quote({this.id, this.content, this.deletedAt, this.createdAt, this.updatedAt});

  Quote.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["content"] is String) {
      content = json["content"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
  }

  static List<Quote> fromList(List<Map<String, dynamic>> list) {
    return list.map(Quote.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["content"] = content;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}