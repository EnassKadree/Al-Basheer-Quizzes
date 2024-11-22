class Choices {
  String? content;
  bool? isTrue;

  Choices({this.content, this.isTrue});

  Choices.fromJson(Map<String, dynamic> json) {
    if(json["content"] is String) {
      content = json["content"];
    }
    if(json["is_true"] is bool) {
      isTrue = json["is_true"];
    }
  }

  static List<Choices> fromList(List<Map<String, dynamic>> list) {
    return list.map(Choices.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["content"] = content;
    _data["is_true"] = isTrue;
    return _data;
  }
}