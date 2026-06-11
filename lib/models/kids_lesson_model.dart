class KidsLessonModel {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final int xp;
  final bool locked;
  final double progress;

  const KidsLessonModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.xp,
    required this.locked,
    required this.progress,
  });

  KidsLessonModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? image,
    int? xp,
    bool? locked,
    double? progress,
  }) {
    return KidsLessonModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      image: image ?? this.image,
      xp: xp ?? this.xp,
      locked: locked ?? this.locked,
      progress: progress ?? this.progress,
    );
  }
}