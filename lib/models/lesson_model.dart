class LessonModel {
  final String id;
  final String title;
  final String duration;
  final bool completed;

  const LessonModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.completed,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      duration: json["duration"] ?? "",
      completed: json["completed"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "duration": duration,
      "completed": completed,
    };
  }
}