import 'choice.dart';

class Question {
  int? id;
  String? content;
  int? quizId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  List<Choices>? choices;

  Question({this.id, this.content, this.quizId, this.deletedAt, this.createdAt, this.updatedAt, this.choices});

  Question.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["content"] is String) {
      content = json["content"];
    }
    if(json["quiz_id"] is int) {
      quizId = json["quiz_id"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if(json["choices"] is List) {
      choices = json["choices"] == null ? null : (json["choices"] as List).map((e) => Choices.fromJson(e)).toList();
    }
  }

  static List<Question> fromList(List<Map<String, dynamic>> list) {
    return list.map(Question.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["content"] = content;
    _data["quiz_id"] = quizId;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if(choices != null) {
      _data["choices"] = choices?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}
