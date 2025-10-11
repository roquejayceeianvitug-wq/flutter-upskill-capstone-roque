import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// No UI imports needed here
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

class NotificationHelper {
  // Day 7: Background Execution
  // - Plan: explore `workmanager` or `android_alarm_manager_plus` to run a background
  //   task every 15 minutes on Android that fetches the Firebase DB and triggers
  //   a notification when `riskdetected` is true.
  // - See DAY_7.md at the repo root for full notes and implementation guidance.

  NotificationHelper._privateConstructor();

  static final NotificationHelper instance =
      NotificationHelper._privateConstructor();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // Initialize timezones for scheduling
    tzdata.initializeTimeZones();

    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
    );

    await _plugin.initialize(initSettings);
  }

  Future<void> showFloodAlertNow() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'flood_alerts',
          'Flood Alerts',
          channelDescription: 'Alerts for dangerous roads',
          importance: Importance.max,
          priority: Priority.high,
          ticker: 'ticker',
        );

    const NotificationDetails generalNotificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _plugin.show(
      0,
      'Flood Alert',
      'Road ahead maybe dangerous',
      generalNotificationDetails,
    );
  }

  Future<void> scheduleFloodAlert(DateTime scheduledDate) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'flood_alerts',
          'Flood Alerts',
          channelDescription: 'Alerts for dangerous roads',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );

    final tz.TZDateTime tzDate = tz.TZDateTime.from(scheduledDate, tz.local);

    await _plugin.zonedSchedule(
      1,
      'Flood Alert',
      'Road ahead maybe dangerous',
      tzDate,
      platformDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.wallClockTime,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }
}
