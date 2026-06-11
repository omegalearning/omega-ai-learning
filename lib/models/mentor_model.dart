class LessonModel {
  final String id;
  final String moduleId;
  final String title;
  final String description;
  final int xp;
  final int coins;
  final int durationMinutes;
  final bool voiceSupported;
  final bool aiSupported;

  const LessonModel({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.description,
    required this.xp,
    required this.coins,
    required this.durationMinutes,
    required this.voiceSupported,
    required this.aiSupported,
  });
}