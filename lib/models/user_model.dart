class UserModel {
  final String id;
  final String name;
  final String email;
  final String image;

  final int completedCourses;
  final int certificates;

  final int xp;
  final int level;

  final List<String> wishlist;
  final List<String> enrolledCourses;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.image,
    required this.completedCourses,
    required this.certificates,
    this.xp = 0,
    this.level = 1,
    this.wishlist = const [],
    this.enrolledCourses = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      image: json["image"] ?? "",
      completedCourses: json["completedCourses"] ?? 0,
      certificates: json["certificates"] ?? 0,
      xp: json["xp"] ?? 0,
      level: json["level"] ?? 1,
      wishlist:
          List<String>.from(json["wishlist"] ?? []),
      enrolledCourses:
          List<String>.from(json["enrolledCourses"] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "image": image,
      "completedCourses": completedCourses,
      "certificates": certificates,
      "xp": xp,
      "level": level,
      "wishlist": wishlist,
      "enrolledCourses": enrolledCourses,
    };
  }
}