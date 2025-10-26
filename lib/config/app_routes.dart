import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/map_screen.dart';
import '../screens/background_screen.dart';
import '../screens/weather_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/post_list_screen.dart';
import '../pages/home_page.dart';
import '../pages/emergency_resources_page.dart';
import '../pages/resource_items_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String home = '/';
  static const String map = '/map';
  static const String background = '/background';
  static const String weather = '/weather';
  static const String notifications = '/notifications';
  static const String posts = '/posts';
  static const String day2Home = '/day2-home';
  static const String emergencyResources = '/emergency-resources';

  static Map<String, WidgetBuilder> getRoutes({
    required bool isDarkMode,
    required VoidCallback onThemeToggle,
  }) {
    return {
      login: (context) => const LoginScreen(),
      home: (context) => const DashboardScreen(),
      dashboard: (context) => const DashboardScreen(),
      map: (context) => const MapScreen(),
      background: (context) => const BackgroundScreen(),
      weather: (context) => const WeatherScreen(),
      notifications: (context) => const NotificationScreen(),
      posts: (context) => const PostListScreen(),
      day2Home: (context) => MyHomePage(
            title: 'DRYV Pampanga Flood Guide',
            isDarkMode: isDarkMode,
            onThemeToggle: onThemeToggle,
          ),
      emergencyResources: (context) => const EmergencyResourcesPage(),
    };
  }

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    // Handle dynamic routes for resource items
    if (settings.name!.startsWith('/resource/')) {
      final resourceName = settings.name!.split('/')[2];
      return MaterialPageRoute(
        builder: (context) => ResourceItemsPage(resourceName: resourceName),
      );
    }
    return null;
  }
}
