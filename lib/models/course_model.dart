class CourseModel {
  final String id;
  final String learningPathId;
  final String title;
  final String shortDescription;
  final String thumbnail;
  final String difficulty;
  final int durationMinutes;
  final int totalLessons;
  final int xpReward;
  final bool certificateEnabled;

  // Legacy fields
  final String description;
  final String category;
  final String instructor;
  final String image;
  final double price;
  final double rating;
  final int students;
  final bool isBestSeller;

  const CourseModel({
    required this.id,
    this.learningPathId = '',
    required this.title,
    this.shortDescription = '',
    this.thumbnail = '',
    this.difficulty = 'Beginner',
    this.durationMinutes = 0,
    this.totalLessons = 0,
    this.xpReward = 0,
    this.certificateEnabled = false,

    // Legacy defaults
    this.description = '',
    this.category = '',
    this.instructor = '',
    this.image = '',
    this.price = 0,
    this.rating = 0,
    this.students = 0,
    this.isBestSeller = false,
  });
}