import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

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
      title: 'DRYV FLOOD NAV APP',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
            ),
      home: MyHomePage(
        title: 'DRYV FLOOD NAV APP',
        isDarkMode: _isDarkMode,
        onThemeToggle: () {
          setState(() {
            _isDarkMode = !_isDarkMode;
          });
        },
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  final String title;
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuCard(
              context,
              icon: Icons.map,
              title: "Flood Map",
              page: const FloodMapPage(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.route,
              title: "Safe Routes",
              page: const SafeRoutesPage(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.phone_in_talk,
              title: "Emergency Hotlines",
              page: const EmergencyPage(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.bookmark,
              title: "Saved Locations",
              page: const SavedLocationsPage(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.settings,
              title: "Settings",
              page: const SettingsPage(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.info,
              title: "About & Help",
              page: const AboutPage(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text(
            "Last Updated: No Data",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required IconData icon, required String title, required Widget page}) {
    return GestureDetector(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (context) => page)),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

// ================== PAGES =====================

class FloodMapPage extends StatelessWidget {
  const FloodMapPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("Flood Map", "🗺️ Flood Map Feature Coming Soon");
  }
}

class SafeRoutesPage extends StatelessWidget {
  const SafeRoutesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("Safe Routes", "🚗 Safe Routes Feature Coming Soon");
  }
}

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("Emergency Hotlines",
        "📞 Emergency Hotlines Feature Coming Soon");
  }
}

class SavedLocationsPage extends StatelessWidget {
  const SavedLocationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("Saved Locations",
        "📍 Saved Locations Feature Coming Soon");
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("Settings", "⚙️ Settings Page");
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold("About & Help",
        "ℹ️ DRYV Flood Navigation App\n\nVersion 1.0 (Frontend Only)");
  }
}

// Reusable scaffold builder for pages
Widget _buildScaffold(String title, String bodyText) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Text(bodyText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
    ),
  );
}
