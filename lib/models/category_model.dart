class CategoryModel {
  final String id;
  final String title;
  final String icon;
  final bool isActive;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.icon,
    this.isActive = true,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      icon: json["icon"] ?? "",
      isActive: json["isActive"] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "icon": icon,
      "isActive": isActive,
    };
  }
}