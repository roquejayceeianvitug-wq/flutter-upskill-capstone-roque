import 'dart:convert';
import 'package:workmanager/workmanager.dart';
import 'package:http/http.dart' as http;
import 'notification_helper.dart';

// Keep the task name in one place
const String fetchRiskTask = 'fetchRiskTask';

// TODO: Replace with your Firebase Realtime Database or REST endpoint
const String firebaseRiskUrl = '<INSERT_FIREBASE_DB_URL_HERE>';

/// Background callback executed by Workmanager.
/// This must be a top-level function or static
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Only handle our specific task
    if (task == fetchRiskTask) {
      try {
        final uri = Uri.parse(firebaseRiskUrl);
        final resp = await http.get(uri).timeout(const Duration(seconds: 15));
        if (resp.statusCode == 200) {
          final data = json.decode(resp.body);
          // Basic heuristic: look for a boolean `riskdetected` field, or truthy value
          final risk = data is Map && data['riskdetected'] == true;
          if (risk) {
            // Show a notification using the existing helper
            await NotificationHelper.instance.showFloodAlertNow();
          }
        }
      } catch (e) {
        // Swallow errors; Workmanager will schedule next run.
      }
    }

    // Return true when the task executed successfully (even if nothing detected)
    return Future.value(true);
  });
}
