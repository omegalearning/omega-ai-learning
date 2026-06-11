class Validators {
  Validators._();

  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "This field is required";
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    final regex = RegExp(
      r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$',
    );

    if (!regex.hasMatch(value.trim())) {
      return "Enter a valid email";
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.length < 6) {
      return "Minimum 6 characters required";
    }

    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().length < 2) {
      return "Enter a valid name";
    }

    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.length != 10) {
      return "Enter a valid mobile number";
    }

    return null;
  }
}