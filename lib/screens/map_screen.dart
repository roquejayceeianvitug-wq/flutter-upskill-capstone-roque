import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../helpers/location_helper.dart';
import '../helpers/notification_helper.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  Position? _userPosition;
  List<FloodZone> _floodZones = [];
  bool _isLoading = true;
  String _statusMessage = 'Initializing map...';
  bool _isInFloodZone = false;

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    setState(() {
      _statusMessage = 'Loading flood zones...';
    });

    // Load Pampanga flood zones
    _floodZones = FloodZone.getPampangaFloodZones();

    setState(() {
      _statusMessage = 'Getting your location...';
    });

    // Get user location
    final position = await LocationHelper.getCurrentLocation();
    if (position != null) {
      setState(() {
        _userPosition = position;
        _isLoading = false;
        _statusMessage = 'Map ready!';
      });

      // Check if user is in flood zone
      _checkFloodZoneStatus();

      // Move map to user location
      _mapController.move(
        LatLng(position.latitude, position.longitude),
        15.0,
      );
    } else {
      setState(() {
        _isLoading = false;
        _statusMessage = 'Unable to get location. Using default view.';
      });

      // Default to San Fernando, Pampanga
      _mapController.move(
        LatLng(15.0394, 120.6797),
        12.0,
      );
    }
  }

  void _checkFloodZoneStatus() {
    if (_userPosition != null) {
      bool inFloodZone =
          LocationHelper.isInFloodZone(_userPosition!, _floodZones);

      if (inFloodZone != _isInFloodZone) {
        setState(() {
          _isInFloodZone = inFloodZone;
        });

        if (inFloodZone) {
          // Show flood alert notification
          NotificationHelper.showInstantNotification(
            title: "⚠️ Flood Zone Alert",
            body: "You are currently in a flood-prone area. Stay alert!",
          );
        }
      }
    }
  }

  List<Marker> _buildMarkers() {
    List<Marker> markers = [];

    // Add flood zone markers
    for (var zone in _floodZones) {
      Color markerColor;
      IconData markerIcon;

      switch (zone.severity) {
        case 'high':
          markerColor = Colors.red;
          markerIcon = Icons.warning;
          break;
        case 'medium':
          markerColor = Colors.orange;
          markerIcon = Icons.info;
          break;
        default:
          markerColor = Colors.yellow;
          markerIcon = Icons.notifications;
      }

      markers.add(
        Marker(
          point: LatLng(zone.latitude, zone.longitude),
          width: 50,
          height: 50,
          child: GestureDetector(
            onTap: () => _showFloodZoneInfo(zone),
            child: Container(
              decoration: BoxDecoration(
                color: markerColor.withOpacity(0.8),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                markerIcon,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      );
    }

    // Add user location marker
    if (_userPosition != null) {
      markers.add(
        Marker(
          point: LatLng(_userPosition!.latitude, _userPosition!.longitude),
          width: 40,
          height: 40,
          child: Container(
            decoration: BoxDecoration(
              color: _isInFloodZone ? Colors.red : Colors.blue,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: Icon(
              Icons.person_pin_circle,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      );
    }

    return markers;
  }

  List<CircleMarker> _buildFloodZoneCircles() {
    return _floodZones.map((zone) {
      Color circleColor;

      switch (zone.severity) {
        case 'high':
          circleColor = Colors.red.withOpacity(0.3);
          break;
        case 'medium':
          circleColor = Colors.orange.withOpacity(0.3);
          break;
        default:
          circleColor = Colors.yellow.withOpacity(0.3);
      }

      return CircleMarker(
        point: LatLng(zone.latitude, zone.longitude),
        radius: zone.radiusInMeters / 10, // Approximate visual radius
        color: circleColor,
        borderColor: circleColor.withOpacity(0.8),
        borderStrokeWidth: 2,
        useRadiusInMeter: false,
      );
    }).toList();
  }

  void _showFloodZoneInfo(FloodZone zone) {
    String distance = '';
    if (_userPosition != null) {
      double distanceInMeters = LocationHelper.calculateDistance(
        _userPosition!.latitude,
        _userPosition!.longitude,
        zone.latitude,
        zone.longitude,
      );
      distance =
          '\nDistance: ${LocationHelper.formatDistance(distanceInMeters)}';
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                zone.severity == 'high' ? Icons.warning : Icons.info,
                color: zone.severity == 'high' ? Colors.red : Colors.orange,
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(zone.name)),
            ],
          ),
          content: Text(
            'Flood Risk: ${zone.severity.toUpperCase()}\n'
            'Coverage: ${LocationHelper.formatDistance(zone.radiusInMeters)}'
            '$distance',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _mapController.move(
                  LatLng(zone.latitude, zone.longitude),
                  16.0,
                );
              },
              child: const Text('Go to Location'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 8-9: Flood Map'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud),
            tooltip: 'Weather (Day 5)',
            onPressed: () => Navigator.pushNamed(context, '/weather'),
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            tooltip: 'Notifications (Day 6)',
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
          IconButton(
            icon: const Icon(Icons.schedule),
            tooltip: 'Background (Day 7)',
            onPressed: () => Navigator.pushNamed(context, '/background'),
          ),
          IconButton(
            icon: Icon(_isInFloodZone ? Icons.warning : Icons.location_on),
            color: _isInFloodZone ? Colors.red : null,
            onPressed: () {
              if (_userPosition != null) {
                _mapController.move(
                  LatLng(_userPosition!.latitude, _userPosition!.longitude),
                  15.0,
                );
              }
            },
            tooltip: _isInFloodZone ? 'In Flood Zone!' : 'Center on Location',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _initializeMap,
            tooltip: 'Refresh Location',
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 20),
                  Text(_statusMessage),
                ],
              ),
            )
          : Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: _userPosition != null
                        ? LatLng(
                            _userPosition!.latitude, _userPosition!.longitude)
                        : LatLng(15.0394, 120.6797), // San Fernando, Pampanga
                    initialZoom: 13.0,
                    minZoom: 5.0,
                    maxZoom: 18.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.flood_alert_app',
                    ),
                    CircleLayer(circles: _buildFloodZoneCircles()),
                    MarkerLayer(markers: _buildMarkers()),
                  ],
                ),
                // Status indicator
                Positioned(
                  bottom: 100,
                  left: 16,
                  right: 16,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Icon(
                            _isInFloodZone ? Icons.warning : Icons.check_circle,
                            color: _isInFloodZone ? Colors.red : Colors.green,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _isInFloodZone
                                  ? 'WARNING: You are in a flood zone!'
                                  : 'Safe: No flood zones nearby',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color:
                                    _isInFloodZone ? Colors.red : Colors.green,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => _buildFloodZonesList(),
          );
        },
        tooltip: 'View Flood Zones',
        child: const Icon(Icons.list),
      ),
    );
  }

  Widget _buildFloodZonesList() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Pampanga Flood Zones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _floodZones.length,
              itemBuilder: (context, index) {
                final zone = _floodZones[index];
                String distance = '';

                if (_userPosition != null) {
                  double distanceInMeters = LocationHelper.calculateDistance(
                    _userPosition!.latitude,
                    _userPosition!.longitude,
                    zone.latitude,
                    zone.longitude,
                  );
                  distance = LocationHelper.formatDistance(distanceInMeters);
                }

                return ListTile(
                  leading: Icon(
                    zone.severity == 'high' ? Icons.warning : Icons.info,
                    color: zone.severity == 'high'
                        ? Colors.red
                        : zone.severity == 'medium'
                            ? Colors.orange
                            : Colors.yellow[700],
                  ),
                  title: Text(zone.name),
                  subtitle: Text(
                      'Risk: ${zone.severity.toUpperCase()}${distance.isNotEmpty ? ' • $distance away' : ''}'),
                  onTap: () {
                    Navigator.pop(context);
                    _mapController.move(
                      LatLng(zone.latitude, zone.longitude),
                      16.0,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
