import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/services/hive_storage_service.dart';

class FirebaseNotificationService {
  final FirebaseMessaging _messaging;
  final HiveStorageService hiveStorageService;

  FirebaseNotificationService(this._messaging, this.hiveStorageService);

  Future<void> initialize() async {
    // Request permissions for iOS
    await _messaging.requestPermission();

    // Get the device token
    String? token = await _messaging.getToken();
    print('[FCM] Device Token: $token');
    await hiveStorageService.saveAny("fcm_token", token);

    // Listen for foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(
        '[FCM] Foreground Message: ${message.notification?.title} - ${message.notification?.body}',
      );
      Get.snackbar(
        "New Notification",
        message.notification?.title ?? "",
      ).show();
      // Handle foreground notification here
    });

    // Listen for background & terminated state messages
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('[FCM] Message opened app: ${message.notification?.title}');
      // Handle notification tap
    });
  }

  Future<void> subscribeToTopic(String topic) async {
    await _messaging.subscribeToTopic(topic);
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging.unsubscribeFromTopic(topic);
  }
}
