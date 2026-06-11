import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseNotificationService {
  FirebaseNotificationService._();

  static final FirebaseNotificationService instance =
      FirebaseNotificationService._();

  final FirebaseMessaging messaging =
      FirebaseMessaging.instance;

  Future<void> initialize() async {
    await messaging.requestPermission();

    await messaging.getToken();

    FirebaseMessaging.onMessage.listen((event) {});
  }

  Future<void> subscribe(
    String topic,
  ) {
    return messaging.subscribeToTopic(topic);
  }

  Future<void> unsubscribe(
    String topic,
  ) {
    return messaging.unsubscribeFromTopic(topic);
  }
}