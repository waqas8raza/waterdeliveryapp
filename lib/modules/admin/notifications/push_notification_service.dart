import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'service/notification_cervice.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log("🔔 Handling a background message: ${message.messageId}");
  await NotificationService.showNotification(
    title: message.notification?.title ?? "No Title",
    body: message.notification?.body ?? "No Body",
    payload: message.data['click_action'],
    imageUrl: message.notification?.android?.imageUrl ?? message.data['image'],
  );
}

class PushNotificationService {
  static Future<void> init(String userId) async {
    await Firebase.initializeApp();

    // Initialize local notifications
    await NotificationService().initNotification();

    // Background handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Request permission
    NotificationSettings settings = await FirebaseMessaging.instance
        .requestPermission();
    log('🔑 Permission granted: ${settings.authorizationStatus}');

    // Get and store FCM token
    // String? token = await FirebaseMessaging.instance.getToken();
    // if (token != null) {
    //   log("📱 FCM Token: $token");
    //   await FirebaseFirestore.instance.collection('users').doc(userId).set({
    //     'deviceToken': token,
    //   }, SetOptions(merge: true));
    // }

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log("📩 Foreground message: ${message.notification?.title}");
      NotificationService.showNotification(
        title: message.notification?.title ?? "No Title",
        body: message.notification?.body ?? "No Body",
        payload: message.data['click_action'],
        imageUrl:
            message.notification?.android?.imageUrl ?? message.data['image'],
      );
    });

    // Opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log("📲 Opened from background: ${message.notification?.title}");
      NotificationService.handleNotificationTap(message.data['click_action']);
    });

    // Handle initial message (app opened from terminated state)
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();
    if (initialMessage != null) {
      NotificationService.handleNotificationTap(
        initialMessage.data['click_action'],
      );
    }
  }
}
