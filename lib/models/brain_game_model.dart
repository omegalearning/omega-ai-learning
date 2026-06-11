class BrainGameModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final String difficulty;
  final int xp;
  final bool isPremium;

  const BrainGameModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.difficulty,
    required this.xp,
    this.isPremium = false,
  });
}