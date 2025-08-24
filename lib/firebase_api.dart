import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotification() async {
    await _firebaseMessaging.requestPermission();

    final fcmToken = await _firebaseMessaging.getToken();
    print('FCM Token: $fcmToken'); // You can remove this in production

    // Subscribe the device to a topic (e.g., "all")
    await _firebaseMessaging.subscribeToTopic('all');
  }
}
