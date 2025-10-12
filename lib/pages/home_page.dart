import 'package:flutter/material.dart';

// ================== HOME PAGE (StatefulWidget with Toggle Demo) ==================
class MyHomePage extends StatefulWidget {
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
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  bool _showWidgetDemo = false;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleView() {
    setState(() {
      _showWidgetDemo = !_showWidgetDemo;
      if (_showWidgetDemo) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _showWidgetDemo ? 'Widget Warfare Demo' : widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _slideAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              // Original App View
              Transform.translate(
                offset: Offset(
                    -MediaQuery.of(context).size.width * _slideAnimation.value,
                    0),
                child: Opacity(
                  opacity: 1.0 - _slideAnimation.value,
                  child: _buildOriginalAppView(),
                ),
              ),
              // Widget Demo View
              Transform.translate(
                offset: Offset(
                  MediaQuery.of(context).size.width *
                      (1.0 - _slideAnimation.value),
                  0,
                ),
                child: Opacity(
                  opacity: _slideAnimation.value,
                  child: _buildWidgetDemoView(),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FloatingActionButton.extended(
            onPressed: _toggleView,
            backgroundColor: _showWidgetDemo
                ? Theme.of(context).colorScheme.secondary
                : Theme.of(context).colorScheme.primary,
            foregroundColor: _showWidgetDemo
                ? Theme.of(context).colorScheme.onSecondary
                : Theme.of(context).colorScheme.onPrimary,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                _showWidgetDemo ? Icons.apps : Icons.psychology,
                key: ValueKey(_showWidgetDemo),
              ),
            ),
            label: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                _showWidgetDemo ? 'Original App' : 'Widget Demo',
                key: ValueKey(_showWidgetDemo),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            heroTag: "toggleDemo",
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _showWidgetDemo
                    ? "Widget Warfare: StatelessWidget vs StatefulWidget"
                    : "Last Updated: No Data",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  fontStyle: FontStyle.italic,
                  fontSize: 12,
                ),
              ),
              if (_showWidgetDemo)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color:
                        Theme.of(context).colorScheme.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Demo Mode',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOriginalAppView() {
    return Padding(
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
    );
  }

  Widget _buildWidgetDemoView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Widget Warfare Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.psychology,
                      size: 32,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Day 2: Widget Warfare',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Pampanga Emergency Resources\\nStatelessWidget vs StatefulWidget Demo',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pushNamed(
                            context, '/emergency-resources'),
                        icon: const Icon(Icons.emergency, size: 18),
                        label: const Text('Emergency Resources'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _toggleView(),
                        icon: const Icon(Icons.apps, size: 18),
                        label: const Text('Original App'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Widget Concepts Cards
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _buildConceptCard(
                  'StatelessWidget',
                  'Immutable UI\\nNo State Changes',
                  Icons.stop_circle,
                  Colors.blue,
                  'Categories List\\nEmergency Contacts',
                ),
                _buildConceptCard(
                  'StatefulWidget',
                  'Mutable UI\\nDynamic State',
                  Icons.refresh,
                  Colors.green,
                  'Search & Filter\\nLoading States',
                ),
                _buildConceptCard(
                  'ListView Builder',
                  'Dynamic Lists\\nScroll Performance',
                  Icons.list,
                  Colors.orange,
                  'Emergency Resources\\nScrollable Content',
                ),
                _buildConceptCard(
                  'Navigation',
                  'Multi-Screen\\nRoute Management',
                  Icons.navigation,
                  Colors.purple,
                  'Named Routes\\nPage Transitions',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConceptCard(String title, String subtitle, IconData icon,
      Color color, String example) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                example,
                style: TextStyle(
                  fontSize: 9,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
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
              Icon(icon,
                  size: 50, color: Theme.of(context).colorScheme.primary),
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

// ================== ORIGINAL APP PAGES ==================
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
    return _buildScaffold(
        "Emergency Hotlines", "📞 Emergency Hotlines Feature Coming Soon");
  }
}

class SavedLocationsPage extends StatelessWidget {
  const SavedLocationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildScaffold(
        "Saved Locations", "📍 Saved Locations Feature Coming Soon");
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
        "ℹ️ DRYV Flood Navigation App\\n\\nVersion 1.0 (Frontend Only)");
  }
}

// Reusable scaffold builder for pages
Widget _buildScaffold(String title, String bodyText) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Text(bodyText,
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
    ),
  );
}
