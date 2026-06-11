class LearningModuleModel {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String image;
  final String ageGroup;
  final int lessons;
  final double progress;
  final bool isFree;

  const LearningModuleModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.image,
    required this.ageGroup,
    required this.lessons,
    required this.progress,
    this.isFree = true,
  });
}