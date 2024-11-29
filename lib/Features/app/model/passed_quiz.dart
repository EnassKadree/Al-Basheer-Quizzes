class PassedQuiz {
  int? id;
  int? studentId;
  int? quizId;
  int? mark;
  int? fullMark;
  int? time;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? subjectName;
  String? unitName;
  int? quizOrder;

  PassedQuiz({this.id, this.studentId, this.quizId, this.mark, this.fullMark, this.time, this.deletedAt, this.createdAt, this.updatedAt, this.subjectName, this.unitName, this.quizOrder});

  PassedQuiz.fromJson(Map<String, dynamic> json) {
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["student_id"] is int) {
      studentId = json["student_id"];
    }
    if(json["quiz_id"] is int) {
      quizId = json["quiz_id"];
    }
    if(json["mark"] is int) {
      mark = json["mark"];
    }
    if(json["full_mark"] is int) {
      fullMark = json["full_mark"];
    }
    if(json["time"] is int) {
      time = json["time"];
    }
    deletedAt = json["deleted_at"];
    if(json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if(json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if(json["subject_name"] is String) {
      subjectName = json["subject_name"];
    }
    if(json["unit_name"] is String) {
      unitName = json["unit_name"];
    }
    if(json["quiz_order"] is int) {
      quizOrder = json["quiz_order"];
    }
  }

  static List<PassedQuiz> fromList(List<Map<String, dynamic>> list) {
    return list.map(PassedQuiz.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["student_id"] = studentId;
    _data["quiz_id"] = quizId;
    _data["mark"] = mark;
    _data["full_mark"] = fullMark;
    _data["time"] = time;
    _data["deleted_at"] = deletedAt;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["subject_name"] = subjectName;
    _data["unit_name"] = unitName;
    _data["quiz_order"] = quizOrder;
    return _data;
  }
}