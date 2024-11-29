import 'choice.dart';

class Question {
  int? id;
  String? content;
  int? quizId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  List<Choice>? choices;
  String? correctAnswer;

  Question({this.id, this.content, this.quizId, this.deletedAt, this.createdAt, this.updatedAt, this.choices, this.correctAnswer});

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
    if(json["correct_answer"] is String) {
      correctAnswer = json["correct_answer"];
    }
    if(json["choices"] is List) {
      choices = json["choices"] == null ? null : (json["choices"] as List).map((e) => Choice.fromJson(e)).toList();
    }
  }

  static List<Question> fromList(List<Map<String, dynamic>> list) {
    return list.map(Question.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["content"] = content;
    data["quiz_id"] = quizId;
    data["deleted_at"] = deletedAt;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    data["correct_answer"] = correctAnswer;
    if(choices != null) {
      data["choices"] = choices?.map((e) => e.toJson()).toList();
    }
    return data;
  }
}
