class LearningCategoryModel {
  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final int sortOrder;
  final bool featured;
  final bool active;

  const LearningCategoryModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.sortOrder,
    required this.featured,
    required this.active,
  });

  factory LearningCategoryModel.fromMap(Map<String, dynamic> map) {
    return LearningCategoryModel(
      id: map['id'],
      title: map['title'],
      subtitle: map['subtitle'],
      icon: map['icon'],
      sortOrder: map['sortOrder'],
      featured: map['featured'],
      active: map['active'],
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'icon': icon,
        'sortOrder': sortOrder,
        'featured': featured,
        'active': active,
      };
}