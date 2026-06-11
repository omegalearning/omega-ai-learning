class LearningPathModel {
  final String id;
  final String categoryId;
  final String title;
  final String description;
  final int totalCourses;
  final int estimatedHours;

  const LearningPathModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.totalCourses,
    required this.estimatedHours,
  });
}