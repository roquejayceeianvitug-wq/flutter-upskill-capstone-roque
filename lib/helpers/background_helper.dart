import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'notification_helper.dart';

class BackgroundHelper {
  static Timer? _periodicTimer;
  static bool _isInitialized = false;

  // Initialize the background service
  static void initialize() {
    _isInitialized = true;
    print("Background service initialized");
  }

  // Start periodic checking every 15 minutes
  static void registerTask() {
    if (!_isInitialized) {
      print("Background service not initialized");
      return;
    }

    // Cancel existing timer if any
    _periodicTimer?.cancel();

    // Start periodic timer for every 15 minutes
    _periodicTimer = Timer.periodic(
      const Duration(minutes: 15),
      (timer) => _checkFloodAlert(),
    );

    // Also check immediately when starting
    _checkFloodAlert();

    print("Periodic flood alert checking started (every 15 minutes)");
  }

  // Stop all background tasks
  static void cancelAllTasks() {
    _periodicTimer?.cancel();
    _periodicTimer = null;
    print("Background tasks cancelled");
  }

  // Check Firebase for flood alerts
  static Future<void> _checkFloodAlert() async {
    try {
      // Firebase Realtime Database URL for flood alert data
      // Replace with your actual Firebase database URL
      const url =
          "https://flutter-flood-alert-default-rtdb.firebaseio.com/alert.json";

      print("Checking flood alert data from Firebase...");

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print("Firebase response: $data");

        // Check if Firebase data indicates risk detected
        // Example Firebase data structure: {"riskdetected": true}
        if (data != null && data['riskdetected'] == true) {
          print("Flood risk detected! Sending notification...");

          await NotificationHelper.showInstantNotification(
            title: "🚨 Flood Alert",
            body: "Road ahead may be dangerous!",
          );
        } else {
          print("No flood risk detected");
        }
      } else {
        print("Failed to fetch flood data: ${response.statusCode}");
      }
    } catch (e) {
      print("Background fetch error: $e");
    }
  }

  // Manual test function
  static Future<void> testFloodAlert() async {
    await _checkFloodAlert();
  }

  // Check if service is running
  static bool get isRunning => _periodicTimer?.isActive ?? false;
}
