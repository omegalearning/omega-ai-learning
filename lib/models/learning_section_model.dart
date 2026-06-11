class LearningSectionModel {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final String route;
  final int courseCount;
  final bool featured;

  const LearningSectionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.route,
    required this.courseCount,
    required this.featured,
  });
}