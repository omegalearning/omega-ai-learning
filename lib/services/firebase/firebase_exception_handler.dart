class FirebaseExceptionHandler {
  FirebaseExceptionHandler._();

  static String message(Object error) {
    final text = error.toString().toLowerCase();

    if (text.contains("network")) {
      return "Please check your internet connection.";
    }

    if (text.contains("permission")) {
      return "Permission denied.";
    }

    if (text.contains("user-not-found")) {
      return "User not found.";
    }

    if (text.contains("wrong-password")) {
      return "Incorrect password.";
    }

    if (text.contains("email-already-in-use")) {
      return "Email already exists.";
    }

    return "Something went wrong.";
  }
}