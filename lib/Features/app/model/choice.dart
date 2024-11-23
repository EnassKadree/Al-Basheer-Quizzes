class Choice {
  String? content;
  bool? isTrue;

  Choice({this.content, this.isTrue});

  Choice.fromJson(Map<String, dynamic> json) {
    if(json["content"] is String) {
      content = json["content"];
    }
    if(json["is_true"] is bool) {
      isTrue = json["is_true"];
    }
  }

  static List<Choice> fromList(List<Map<String, dynamic>> list) {
    return list.map(Choice.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["content"] = content;
    data["is_true"] = isTrue;
    return data;
  }
}