import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:rbx_counter/firebase_options.dart';
import 'package:flutter/material.dart';
import 'notification_service.dart';

@pragma('vm:entry-point')
Future<void> alarmCallback() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService.initialize(isBackground: true); // Initialize in background isolate
  print("Alarm Triggered: Sending notification...");
  await NotificationService.showBigPictureNotification();
}

class BackgroundTaskHelper {
  static Future<void> initialize() async {
    await AndroidAlarmManager.initialize();
  }

  static Future<void> schedulePeriodicTask() async {
    const int alarmId = 888; // Use a different ID for fixed schedule
    
    // Calculate the next 3-hour slot
    final now = DateTime.now();
    int nextHour = ((now.hour ~/ 3) + 1) * 3;
    
    DateTime startAt;
    if (nextHour >= 24) {
      startAt = DateTime(now.year, now.month, now.day + 1, 0, 0);
    } else {
      startAt = DateTime(now.year, now.month, now.day, nextHour, 0);
    }

    await AndroidAlarmManager.periodic(
      const Duration(hours: 3),
      alarmId,
      alarmCallback,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      startAt: startAt,
    );
    print("Fixed schedule Alarm set for every 3 hours, starting at: $startAt");
  }
}
