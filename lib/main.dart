import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/emergency_resources_page.dart';
import 'pages/resource_items_page.dart';

void main() {
  runApp(const MyApp());
}

// ================== DAY 2: WIDGET WARFARE ==================
// Demonstrating StatefulWidget for theme management
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DRYV Pampanga Flood Navigation',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
            ),
      // Named Routes for navigation
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(
              title: 'DRYV Pampanga Flood Guide',
              isDarkMode: _isDarkMode,
              onThemeToggle: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
        '/emergency-resources': (context) => const EmergencyResourcesPage(),
        '/original-app': (context) => MyHomePage(
              title: 'DRYV Pampanga Navigation',
              isDarkMode: _isDarkMode,
              onThemeToggle: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
      },
      onGenerateRoute: (settings) {
        // Handle dynamic routes for resource items
        if (settings.name!.startsWith('/resource/')) {
          final resourceName = settings.name!.split('/')[2];
          return MaterialPageRoute(
            builder: (context) => ResourceItemsPage(resourceName: resourceName),
          );
        }
        return null;
      },
    );
  }
}
