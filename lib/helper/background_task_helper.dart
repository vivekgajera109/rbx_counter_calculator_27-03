import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';
import 'notification_service.dart';

@pragma('vm:entry-point')
Future<void> alarmCallback() async {
  WidgetsFlutterBinding.ensureInitialized();
  print("Alarm Triggered: Sending notification...");
  await NotificationService.showBigPictureNotification();
}

class BackgroundTaskHelper {
  static Future<void> initialize() async {
    await AndroidAlarmManager.initialize();
  }

  static Future<void> schedulePeriodicTask() async {
    // Alarm ID needs to be unique per alarm
    const int alarmId = 0;

    // Using one-minute interval
    await AndroidAlarmManager.periodic(
      const Duration(minutes: 1),
      alarmId,
      alarmCallback, // Reference top-level function
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      startAt: DateTime.now().add(const Duration(seconds: 10)),
    );
    print("Periodic Alarm scheduled for every 1 minute.");
  }
}
