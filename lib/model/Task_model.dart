class TaskModel {
  String? id;
  String? title;
  String? subTitle;
  bool? favorite;
  bool? isDeleted;
  int? createdAt;

  TaskModel({
    this.id,
    this.title,
    this.subTitle,
    this.favorite,
    this.isDeleted,
    this.createdAt,
  });

  factory TaskModel.fromJson(String id, Map<String, dynamic> json) {
    return TaskModel(
      id: id,
      title: json["title"],
      subTitle: json["subTitle"],
      favorite: json["favorite"] ?? false,
      isDeleted: json["isDeleted"] ?? false,
      createdAt: json["createdAt"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "subTitle": subTitle,
      "favorite": favorite,
      "isDeleted": isDeleted,
      "createdAt": createdAt,
    };
  }
}