import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../core/services/shared_location_service.dart';

class PeopleMapScreen extends StatefulWidget {
  const PeopleMapScreen({Key? key}) : super(key: key);

  @override
  State<PeopleMapScreen> createState() => _PeopleMapScreenState();
}

class _PeopleMapScreenState extends State<PeopleMapScreen> {
  late Future<List<Map<String, dynamic>>> _peopleFuture;
  final LatLng _center =
      const LatLng(28.6139, 77.2090); // Default center (Delhi)
  Position? _currentPosition;
  bool _isSharing = false;
  bool _hasSharedLocation = false;

  @override
  void initState() {
    super.initState();
    _peopleFuture = SharedLocationService.getNearbySharedLocations();
  }

  Future<void> _shareMyLocation() async {
    setState(() {
      _isSharing = true;
    });

    try {
      // Request location permission
      final permission = await Permission.location.request();
      if (permission != PermissionStatus.granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text(
                    'Location permission is required to share your location')),
          );
        }
        setState(() {
          _isSharing = false;
        });
        return;
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Ask user for name and status in a scrollable dialog
      String? name;
      String? status;
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          final nameController = TextEditingController();
          String? selectedStatus;
          return StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                title: const Text('Share Your Status'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Your Name',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('How do you want to mark yourself?'),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ChoiceChip(
                            label: const Text('Safe'),
                            selected: selectedStatus == 'safe',
                            onSelected: (selected) {
                              setState(() {
                                selectedStatus = 'safe';
                              });
                            },
                          ),
                          const SizedBox(width: 16),
                          ChoiceChip(
                            label: const Text('Requires Help'),
                            selected: selectedStatus == 'help',
                            onSelected: (selected) {
                              setState(() {
                                selectedStatus = 'help';
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      if (nameController.text.trim().isEmpty ||
                          selectedStatus == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'Please enter your name and select a status.')),
                        );
                        return;
                      }
                      name = nameController.text.trim();
                      status = selectedStatus;
                      Navigator.of(context).pop();
                    },
                    child: const Text('Share'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ],
              );
            },
          );
        },
      );
      if (name == null || status == null) {
        setState(() {
          _isSharing = false;
        });
        return;
      }

      setState(() {
        _currentPosition = position;
        _hasSharedLocation = true;
      });

      // Share location with the service
      await SharedLocationService.shareMyLocation(position, status!, name!);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location shared successfully!')),
        );
      }

      // Refresh the people list to include updated locations
      setState(() {
        _peopleFuture = SharedLocationService.getNearbySharedLocations();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to share location: $e')),
        );
      }
    } finally {
      setState(() {
        _isSharing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('People Nearby'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _peopleFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No people nearby.'));
          }
          final people = snapshot.data!;

          // Create list of all markers (people + current user if sharing)
          final allMarkers = <Marker>[
            ...people.map((person) {
              Color markerColor;
              if (person['status'] == 'safe') {
                markerColor = Colors.green;
              } else if (person['status'] == 'help') {
                markerColor = Colors.red;
              } else {
                markerColor = Colors.blue;
              }
              return Marker(
                point: LatLng(person['latitude'], person['longitude']),
                child: Column(
                  children: [
                    Icon(Icons.location_on, color: markerColor, size: 36),
                    Text(
                      person['name'],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              );
            }),
          ];

          return LayoutBuilder(
            builder: (context, constraints) {
              final mapController = MapController();
              return Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter:
                          _currentPosition != null && _hasSharedLocation
                              ? LatLng(_currentPosition!.latitude,
                                  _currentPosition!.longitude)
                              : _center,
                      initialZoom: 13.0,
                      interactionOptions: const InteractionOptions(
                        flags: InteractiveFlag.all, // Enable all gestures
                      ),
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                        subdomains: const ['a', 'b', 'c'],
                        userAgentPackageName: 'com.example.resqlink',
                      ),
                      MarkerLayer(markers: allMarkers),
                    ],
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Column(
                      children: [
                        FloatingActionButton(
                          heroTag: 'zoom_in',
                          mini: true,
                          child: const Icon(Icons.add),
                          onPressed: () {
                            final zoom = mapController.camera.zoom + 1;
                            mapController.move(
                                mapController.camera.center, zoom);
                          },
                        ),
                        const SizedBox(height: 8),
                        FloatingActionButton(
                          heroTag: 'zoom_out',
                          mini: true,
                          child: const Icon(Icons.remove),
                          onPressed: () {
                            final zoom = mapController.camera.zoom - 1;
                            mapController.move(
                                mapController.camera.center, zoom);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSharing ? null : _shareMyLocation,
        icon: _isSharing
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white),
              )
            : Icon(
                _hasSharedLocation ? Icons.my_location : Icons.share_location),
        label: Text(_isSharing
            ? 'Sharing...'
            : _hasSharedLocation
                ? 'Update Location'
                : 'Share My Location'),
        backgroundColor: _hasSharedLocation ? Colors.green : null,
      ),
    );
  }
}
