import 'package:flutter/material.dart';
import '../models/emergency_models.dart';
import 'resource_items_page.dart';

// ================== EMERGENCY RESOURCES PAGE (StatelessWidget Demo) ==================
class EmergencyResourcesPage extends StatelessWidget {
  const EmergencyResourcesPage({super.key});

  // Emergency resource categories data for Pampanga
  final List<EmergencyCategory> categories = const [
    EmergencyCategory(
      name: "Emergency Contacts",
      icon: Icons.emergency,
      color: Colors.red,
      itemCount: 5,
    ),
    EmergencyCategory(
      name: "Evacuation Centers",
      icon: Icons.home_work,
      color: Colors.blue,
      itemCount: 5,
    ),
    EmergencyCategory(
      name: "Emergency Supplies",
      icon: Icons.medical_services,
      color: Colors.green,
      itemCount: 5,
    ),
    EmergencyCategory(
      name: "Safe Routes",
      icon: Icons.alt_route,
      color: Colors.orange,
      itemCount: 5,
    ),
    EmergencyCategory(
      name: "Weather Alerts",
      icon: Icons.warning,
      color: Colors.amber,
      itemCount: 4,
    ),
    EmergencyCategory(
      name: "Community Support",
      icon: Icons.people,
      color: Colors.purple,
      itemCount: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Resources'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => Navigator.pushNamed(context, '/original-app'),
            tooltip: 'Back to Main App',
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Section using Row widget
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                ],
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.emergency_share,
                  size: 32,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pampanga Emergency Resources',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      Text(
                        'Access flood safety resources across Pampanga province',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${categories.length} Resources',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Categories List using ListView
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16.0),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0),
                    leading: CircleAvatar(
                      backgroundColor: category.color.withOpacity(0.2),
                      radius: 30,
                      child: Icon(
                        category.icon,
                        color: category.color,
                        size: 30,
                      ),
                    ),
                    title: Text(
                      category.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Icon(
                          Icons.inventory,
                          size: 16,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text('${category.itemCount} resources available'),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Using Navigator.push for navigation
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResourceItemsPage(
                            resourceName: category.name,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
