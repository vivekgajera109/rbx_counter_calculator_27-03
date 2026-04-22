import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'remote_config_service.dart';

// Top-level function to handle background messages
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint("Handling a background message: ${message.messageId}");
}

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Helper to log analytics to Firestore (Aggregate Count)
  static Future<void> _logNotificationEvent(String type) async {
    try {
      final now = DateTime.now();
      // Format: YYYY-MM-DD_HH:00 (aligning to 3-hour slots)
      String slotLabel =
          "${now.year}-${now.month}-${now.day}_${(now.hour ~/ 3) * 3}:00";

      DocumentReference docRef =
          _firestore.collection('notification_summaries').doc(slotLabel);

      if (type == 'received') {
        await docRef.set({
          'received_count': FieldValue.increment(1),
          'last_updated': FieldValue.serverTimestamp(),
          'slot': slotLabel,
        }, SetOptions(merge: true));
      } else if (type == 'opened') {
        await docRef.set({
          'opened_count': FieldValue.increment(1),
          'last_updated': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
    } catch (e) {
      debugPrint("Error logging notification event: $e");
    }
  }

  static Future<void> initialize({bool isBackground = false}) async {
    // Request permission for iOS and Android 13+
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      debugPrint('User granted provisional permission');
    } else {
      debugPrint('User declined or has not accepted permission');
    }

    // Explicitly request permission for Android 13+ local notifications
    // ONLY if not in background, as background isolates don't have an Activity context
    if (!isBackground) {
      await _localNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    }

    // Set up local notifications for foreground display
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Using DarwinInitializationSettings for iOS (for flutter_local_notifications ^17+)
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _localNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        debugPrint('Notification clicked with payload: ${response.payload}');
        _logNotificationEvent('opened');
      },
    );

    // Create a high importance channel for Android heads-up notifications
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // name
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.high,
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // Update iOS foreground notification presentation options to allow heads up notifications
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Set background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Handle messages while the app is in the foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Got a message whilst in the foreground!');
      debugPrint('Message data: ${message.data}');

      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      if (notification != null && android != null) {
        _localNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              icon: '@mipmap/ic_launcher',
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
        );
      }
    });

    // Handle when the user taps on a notification that opened the app from the background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('A new onMessageOpenedApp event was published!');
    });

    // Initial token fetch
    await getAndPrintToken();
  }

  // 🚀 Big Picture Notification for specific layout
  static Future<void> showBigPictureNotification() async {
    // Check Remote Config before showing
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;
      // Ensure we have the latest values (especially in background)
      await remoteConfig.fetchAndActivate();
      bool showNotif = remoteConfig.getBool("show_notifications");
      
      if (!showNotif) {
        print("🚫 Notifications ARE DISABLED via Remote Config.");
        return;
      }
    } catch (e) {
      debugPrint("Remote Config Check Error in Notifications: $e");
    }

    final BigPictureStyleInformation bigPictureStyleInformation =
        BigPictureStyleInformation(
      const DrawableResourceAndroidBitmap('notification_banner'),
      contentTitle: '<b>MC - PREMIUM REWARD</b>',
      htmlFormatContentTitle: true,
      summaryText:
          'RBX Central : 5,000 Robux credited to a/c XXXXXXXX046363 Today. Claim now.',
      htmlFormatSummaryText: true,
    );

    final AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'Used for important rewards',
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
      actions: const <AndroidNotificationAction>[
        AndroidNotificationAction(
          'id_1',
          'Check Balance',
          showsUserInterface: true,
        ),
      ],
    );

    NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    print("Attempting to show notification...");
    await _localNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch % 100000,
      'MC - PREMIUM REWARD',
      '5,000 Robux credited to your account.',
      platformChannelSpecifics,
    );
    await _logNotificationEvent('received');
    print("Notification shown call completed.");
  }

  // 🚀 Added static helper method to fetch token manually or for debugging
  static Future<String?> getAndPrintToken() async {
    try {
      String? token = await _firebaseMessaging.getToken();
      debugPrint('🔥 FCM Token: $token');
      return token;
    } catch (e) {
      debugPrint('❌ Failed to get FCM token: $e');
      return null;
    }
  }
}
