import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Initialize notification settings
  static Future<void> init() async {
    // Initialize timezone data
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidInitSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings =
        InitializationSettings(android: androidInitSettings);

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  // Handle notification tap
  static void _onNotificationTapped(NotificationResponse response) {
    // Handle what happens when user taps notification
    print('Notification tapped: ${response.payload}');
  }

  // Show instant flood alert notification
  static Future<void> showInstantNotification({
    String title = '🚨 Flood Alert',
    String body = 'Road ahead may be dangerous!',
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'flood_alert_channel',
      'Flood Alerts',
      channelDescription: 'Channel for flood warning notifications',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'Flood Alert',
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFFF5722), // Orange/red color for urgency
      playSound: true,
      enableVibration: true,
    );

    const NotificationDetails generalNotificationDetails =
        NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      0,
      title,
      body,
      generalNotificationDetails,
      payload: 'flood_alert_instant',
    );
  }

  // Schedule notification (e.g., 5 seconds later)
  static Future<void> scheduleNotification({int seconds = 5}) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'flood_alert_scheduled_channel',
      'Scheduled Flood Alerts',
      channelDescription: 'Scheduled flood warning notifications',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFFF9800), // Amber color for scheduled alerts
      playSound: true,
      enableVibration: true,
    );

    const NotificationDetails generalNotificationDetails =
        NotificationDetails(android: androidDetails);

    await _notificationsPlugin.zonedSchedule(
      1,
      '⏰ Flood Alert (Scheduled)',
      'Please be cautious, flood risk ahead!',
      tz.TZDateTime.now(tz.local).add(Duration(seconds: seconds)),
      generalNotificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'flood_alert_scheduled',
    );
  }

  // Weather-based alert notification
  static Future<void> showWeatherAlert({
    required String title,
    required String message,
    String? weatherCondition,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'weather_alert_channel',
      'Weather Alerts',
      channelDescription: 'Weather-based flood warnings',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF2196F3), // Blue color for weather alerts
      playSound: true,
      enableVibration: true,
    );

    const NotificationDetails generalNotificationDetails =
        NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      2,
      title,
      message,
      generalNotificationDetails,
      payload: 'weather_alert_$weatherCondition',
    );
  }

  // Emergency flood alert with high priority
  static Future<void> showEmergencyAlert() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'emergency_flood_channel',
      'Emergency Flood Alerts',
      channelDescription: 'Critical emergency flood notifications',
      importance: Importance.max,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFD32F2F), // Red color for emergency
      playSound: true,
      enableVibration: true,
      ongoing: true, // Makes notification persistent
      autoCancel: false, // User must manually dismiss
    );

    const NotificationDetails generalNotificationDetails =
        NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      999, // High ID for emergency
      '🚨 EMERGENCY FLOOD ALERT',
      'IMMEDIATE EVACUATION REQUIRED - Seek higher ground now!',
      generalNotificationDetails,
      payload: 'emergency_flood_alert',
    );
  }

  // Cancel specific notification
  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  // Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  // Check if notifications are enabled
  static Future<bool> areNotificationsEnabled() async {
    final bool? result = await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.areNotificationsEnabled();
    return result ?? false;
  }

  // Request notification permissions (Android 13+)
  static Future<bool> requestPermissions() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final bool? grantedNotificationPermission =
        await androidImplementation?.requestNotificationsPermission();

    return grantedNotificationPermission ?? false;
  }
}
