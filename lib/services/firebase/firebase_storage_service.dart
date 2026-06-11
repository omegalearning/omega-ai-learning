import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageService {
  FirebaseStorageService._();

  static final FirebaseStorageService instance =
      FirebaseStorageService._();

  final FirebaseStorage storage =
      FirebaseStorage.instance;

  Future<String> uploadFile({
    required File file,
    required String path,
  }) async {
    final reference = storage.ref(path);

    final task = await reference.putFile(file);

    return task.ref.getDownloadURL();
  }

  Future<void> deleteFile(
    String path,
  ) {
    return storage.ref(path).delete();
  }
}