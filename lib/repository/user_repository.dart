class UserRepository {
  UserRepository._();

  static Map<String, dynamic> _user = {
    "id": "",
    "name": "",
    "email": "",
    "photo": "",
    "joined": "",
  };

  static Map<String, dynamic> getUser() {
    return Map<String, dynamic>.from(_user);
  }

  static void updateUser({
    String? id,
    String? name,
    String? email,
    String? photo,
    String? joined,
  }) {
    if (id != null) {
      _user["id"] = id;
    }

    if (name != null) {
      _user["name"] = name;
    }

    if (email != null) {
      _user["email"] = email;
    }

    if (photo != null) {
      _user["photo"] = photo;
    }

    if (joined != null) {
      _user["joined"] = joined;
    }
  }

  static void logout() {
    _user = {
      "id": "",
      "name": "",
      "email": "",
      "photo": "",
      "joined": "",
    };
  }
}