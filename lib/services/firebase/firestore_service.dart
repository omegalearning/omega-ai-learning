import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance =
      FirestoreService._();

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> setDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) {
    return firestore
        .collection(collection)
        .doc(id)
        .set(data);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String id,
  }) {
    return firestore
        .collection(collection)
        .doc(id)
        .get();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getCollection(
    String collection,
  ) {
    return firestore.collection(collection).snapshots();
  }

  Future<void> delete({
    required String collection,
    required String id,
  }) {
    return firestore
        .collection(collection)
        .doc(id)
        .delete();
  }
}