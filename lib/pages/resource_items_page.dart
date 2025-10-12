import 'package:flutter/material.dart';
import '../models/emergency_models.dart';

// ================== RESOURCE ITEMS PAGE (StatefulWidget Demo) ==================
class ResourceItemsPage extends StatefulWidget {
  final String resourceName;

  const ResourceItemsPage({super.key, required this.resourceName});

  @override
  State<ResourceItemsPage> createState() => _ResourceItemsPageState();
}

class _ResourceItemsPageState extends State<ResourceItemsPage> {
  List<EmergencyResource> items = [];
  List<EmergencyResource> filteredItems = [];
  TextEditingController searchController = TextEditingController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
    searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _loadItems() {
    // Simulate loading delay
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        items = _getResourcesForCategory(widget.resourceName);
        filteredItems = items;
        isLoading = false;
      });
    });
  }

  void _filterItems() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredItems = items.where((item) {
        return item.name.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query);
      }).toList();
    });
  }

  List<EmergencyResource> _getResourcesForCategory(String categoryName) {
    switch (categoryName) {
      case "Emergency Contacts":
        return [
          const EmergencyResource(
              name: "Philippine National Police",
              contact: "117 / 911",
              description: "Emergency police services in Pampanga",
              isAvailable: true),
          const EmergencyResource(
              name: "Pampanga Red Cross Chapter",
              contact: "(045) 455-1070",
              description: "Disaster response and emergency assistance",
              isAvailable: true),
          const EmergencyResource(
              name: "San Fernando Fire Station",
              contact: "(045) 961-2340",
              description: "Fire and rescue services for Central Pampanga",
              isAvailable: true),
          const EmergencyResource(
              name: "PAGASA Pampanga Weather",
              contact: "(045) 963-4334",
              description: "Weather monitoring and flood warnings",
              isAvailable: true),
          const EmergencyResource(
              name: "Pampanga PDRRMO",
              contact: "(045) 455-2210",
              description: "Provincial Disaster Risk Reduction Office",
              isAvailable: true),
        ];
      case "Evacuation Centers":
        return [
          const EmergencyResource(
              name: "San Fernando Sports Complex",
              contact: "San Fernando City",
              description: "Main evacuation center - capacity 500 families",
              isAvailable: true),
          const EmergencyResource(
              name: "Angeles City Gymnasium",
              contact: "Angeles City Hall Compound",
              description: "Large shelter with medical facilities",
              isAvailable: true),
          const EmergencyResource(
              name: "Mabalacat Covered Court",
              contact: "Mabalacat City",
              description: "Community evacuation center - 200 capacity",
              isAvailable: true),
          const EmergencyResource(
              name: "Bacolor Elementary School",
              contact: "Bacolor, Pampanga",
              description: "School-based evacuation site",
              isAvailable: false),
          const EmergencyResource(
              name: "Floridablanca Municipal Hall",
              contact: "Floridablanca, Pampanga",
              description: "Municipal evacuation facility",
              isAvailable: true),
        ];
      case "Emergency Supplies":
        return [
          const EmergencyResource(
              name: "PAMWAD Water Distribution",
              contact: "San Fernando City Hall",
              description: "Clean drinking water distribution point",
              isAvailable: true),
          const EmergencyResource(
              name: "Red Cross Relief Goods",
              contact: "Angeles City Red Cross",
              description: "Food packs and medical supplies",
              isAvailable: true),
          const EmergencyResource(
              name: "DSWD Family Food Packs",
              contact: "DSWD Regional Office III",
              description: "Government emergency food assistance",
              isAvailable: true),
          const EmergencyResource(
              name: "Barangay Emergency Kits",
              contact: "Local Barangay Halls",
              description: "Basic emergency supplies and flashlights",
              isAvailable: true),
          const EmergencyResource(
              name: "Medical Supplies",
              contact: "Jose B. Lingad Memorial Hospital",
              description: "Emergency medical supplies and first aid",
              isAvailable: false),
        ];
      case "Safe Routes":
        return [
          const EmergencyResource(
              name: "North Luzon Expressway (NLEX)",
              contact: "Main evacuation highway",
              description:
                  "Primary route to Metro Manila - avoid during heavy rains",
              isAvailable: true),
          const EmergencyResource(
              name: "MacArthur Highway",
              contact: "Alternative main road",
              description: "Secondary route through town centers",
              isAvailable: true),
          const EmergencyResource(
              name: "Subic-Clark-Tarlac Expressway",
              contact: "SCTEX Route",
              description: "Western route to higher elevation areas",
              isAvailable: true),
          const EmergencyResource(
              name: "Gapan-San Fernando Road",
              contact: "Eastern route",
              description: "Route to Nueva Ecija - check flood levels",
              isAvailable: false),
          const EmergencyResource(
              name: "Angeles-Magalang Road",
              contact: "Mountain route",
              description: "Access to Mt. Arayat area - higher ground",
              isAvailable: true),
        ];
      case "Weather Alerts":
        return [
          const EmergencyResource(
              name: "PAGASA Weather Bulletin",
              contact: "Clark Weather Station",
              description: "Real-time weather updates for Central Luzon",
              isAvailable: true),
          const EmergencyResource(
              name: "Flood Warning System",
              contact: "Pampanga River Basin",
              description: "River water level monitoring and alerts",
              isAvailable: true),
          const EmergencyResource(
              name: "Typhoon Tracking",
              contact: "Regional Weather Center",
              description: "Storm tracking and landfall predictions",
              isAvailable: true),
          const EmergencyResource(
              name: "Dam Water Release Alerts",
              contact: "Angat Dam Operations",
              description: "Water release notifications affecting Pampanga",
              isAvailable: false),
        ];
      case "Community Support":
        return [
          const EmergencyResource(
              name: "Pampanga Volunteer Groups",
              contact: "Various Barangays",
              description: "Local volunteer rescue and assistance teams",
              isAvailable: true),
          const EmergencyResource(
              name: "Kapampangan Relief Network",
              contact: "Social Media Groups",
              description: "Community-driven relief and donation network",
              isAvailable: true),
          const EmergencyResource(
              name: "Church Relief Programs",
              contact: "Holy Rosary Cathedral",
              description: "Faith-based community assistance programs",
              isAvailable: true),
          const EmergencyResource(
              name: "Business Sector Aid",
              contact: "Pampanga Chamber of Commerce",
              description: "Private sector disaster response initiatives",
              isAvailable: true),
          const EmergencyResource(
              name: "Student Volunteer Corps",
              contact: "Holy Angel University",
              description: "University student volunteer programs",
              isAvailable: false),
        ];
      default:
        return [
          EmergencyResource(
              name: "General Resource 1",
              contact: "Contact Info",
              description: "Emergency resource for ${widget.resourceName}",
              isAvailable: true),
          EmergencyResource(
              name: "General Resource 2",
              contact: "Contact Info",
              description: "Another resource for ${widget.resourceName}",
              isAvailable: true),
          EmergencyResource(
              name: "General Resource 3",
              contact: "Contact Info",
              description: "Additional ${widget.resourceName} resource",
              isAvailable: false),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.resourceName),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          // Search Bar using Row layout
          Container(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText:
                          'Search ${widget.resourceName.toLowerCase()}...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.filter_list,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),

          // Items List using ListView
          Expanded(
            child: isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Loading items...'),
                      ],
                    ),
                  )
                : filteredItems.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No resources found',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Try adjusting your search terms',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.7),
                                  ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        itemCount: filteredItems.length,
                        itemBuilder: (context, index) {
                          final item = filteredItems[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12.0),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: item.isAvailable
                                              ? Colors.green.withOpacity(0.2)
                                              : Colors.red.withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          item.isAvailable
                                              ? 'Available'
                                              : 'Unavailable',
                                          style: TextStyle(
                                            color: item.isAvailable
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item.description,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface
                                              .withOpacity(0.7),
                                        ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        item.contact,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                      ),
                                      ElevatedButton.icon(
                                        onPressed: item.isAvailable
                                            ? () {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                        '${item.name} contact info noted!'),
                                                    duration: const Duration(
                                                        seconds: 2),
                                                  ),
                                                );
                                              }
                                            : null,
                                        icon: const Icon(Icons.contact_phone),
                                        label: const Text('Contact'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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
