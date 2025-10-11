# Day 7 — Background Execution

This document outlines the Day 7 plan for adding background execution to the app.

Goals
- Use a background task runner to fetch API data periodically (every 15 minutes).
- Trigger a local notification when the fetched data indicates a risk (e.g., `riskdetected`).
- Start with Android only (iOS background execution is stricter).

Recommended packages to explore
- workmanager — widely used for periodic background work on Android and has Flutter bindings.
- android_alarm_manager_plus — useful for scheduling periodic work on Android even while the app isn't running.

Notes about iOS
- iOS restricts background execution aggressively. Consider starting with Android only to make progress quickly.

API / Data source
- Use the project's Firebase Realtime Database / Firestore as the API for risk detection.
- Firebase DB URL: <INSERT_FIREBASE_DB_URL_HERE>
  - Replace the placeholder above with the actual Firebase Realtime Database URL or Firestore path.
  - The background task should fetch the relevant endpoint and inspect the payload for a `riskdetected` field (or similar).

Design / Implementation suggestions (Android-first)
1. Choose one package to start with: `workmanager` is a good first choice.
2. Implement a background callback that runs every 15 minutes.
   - Note: Android may batch jobs or enforce minimum intervals depending on OS version and battery optimizations. Verify behavior on a test device.
3. In the background callback:
   - Fetch the configured Firebase endpoint.
   - If the response indicates `riskdetected` (or your project's schema equivalent), call into the existing `NotificationHelper` to show a local notification.
4. Keep the background callback lightweight and resilient to network errors — retry or skip silently.

Testing
- Test on a real Android device. Emulators may not reflect background restrictions accurately.
- Use logs to verify background callback execution before wiring notifications.

Further exploration
- Research cross-platform background options (e.g., `flutter_background_fetch`) for possible iOS workarounds.
- Evaluate whether Firebase Cloud Functions + FCM (server-side) could be a more reliable cross-platform solution for push notifications.

Recommendation
- Start Android-only. Create a new branch named `day7-background-execution` and iterate there. This keeps the work focused and avoids iOS-specific blockers.

References
- workmanager: https://pub.dev/packages/workmanager
- android_alarm_manager_plus: https://pub.dev/packages/android_alarm_manager_plus
- flutter_background_fetch: https://pub.dev/packages/background_fetch
# Day 7 — Background Execution

This document outlines the Day 7 plan for adding background execution to the app.

Goals
- Use a background task runner to fetch API data periodically (every 15 minutes).
- Trigger a local notification when the fetched data indicates a risk (e.g., `riskdetected`).
- Start with Android only (iOS background execution is stricter).

Recommended packages to explore
- workmanager — widely used for periodic background work on Android and has Flutter bindings.
- android_alarm_manager_plus — useful for scheduling periodic work on Android even while the app isn't running.

Notes about iOS
- iOS restricts background execution aggressively. Consider starting with Android only to make progress quickly.

API / Data source
- Use the project's Firebase Realtime Database / Firestore as the API for risk detection.
- Firebase DB URL: <INSERT_FIREBASE_DB_URL_HERE>
  - Replace the placeholder above with the actual Firebase Realtime Database URL or Firestore path.
  - The background task should fetch the relevant endpoint and inspect the payload for a `riskdetected` field (or similar).

Design / Implementation suggestions (Android-first)
1. Choose one package to start with: `workmanager` is a good first choice.
2. Implement a background callback that runs every 15 minutes.
   - Note: Android may batch jobs or enforce minimum intervals depending on OS version and battery optimizations. Verify behavior on a test device.
3. In the background callback:
   - Fetch the configured Firebase endpoint.
   - If the response indicates `riskdetected` (or your project's schema equivalent), call into the existing `NotificationHelper` to show a local notification.
4. Keep the background callback lightweight and resilient to network errors — retry or skip silently.

Testing
- Test on a real Android device. Emulators may not reflect background restrictions accurately.
- Use logs to verify background callback execution before wiring notifications.

Further exploration
- Research cross-platform background options (e.g., `flutter_background_fetch`) for possible iOS workarounds.
- Evaluate whether Firebase Cloud Functions + FCM (server-side) could be a more reliable cross-platform solution for push notifications.

Recommendation
- Start Android-only. Create a new branch named `day7-background-execution` and iterate there. This keeps the work focused and avoids iOS-specific blockers.

References
- workmanager: https://pub.dev/packages/workmanager
- android_alarm_manager_plus: https://pub.dev/packages/android_alarm_manager_plus
- flutter_background_fetch: https://pub.dev/packages/background_fetch
