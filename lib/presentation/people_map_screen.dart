// lib/presentation/people_map_screen.dart
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../core/services/shared_location_service.dart';
import '../widgets/common_bottom_app_bar.dart';
import '../routes/app_routes.dart';

/// Clean, stable version of PeopleMapScreen.
/// Fixes:
/// - Duplicated class/imports removed.
/// - Updated to flutter_map 8.x API (`initialCenter`, `initialZoom`).
/// - Dialog constrained to avoid bottom overflow.
/// - Uses SafeArea + SingleChildScrollView.
class PeopleMapScreen extends StatefulWidget {
  const PeopleMapScreen({Key? key}) : super(key: key);

  @override
  State<PeopleMapScreen> createState() => _PeopleMapScreenState();
}

class _PeopleMapScreenState extends State<PeopleMapScreen> {
  late Future<List<Map<String, dynamic>>> _peopleFuture;
  final LatLng _center = const LatLng(28.6139, 77.2090);
  Position? _currentPosition;
  bool _isSharing = false;
  bool _hasSharedLocation = false;

  @override
  void initState() {
    super.initState();
    _peopleFuture = SharedLocationService.getNearbySharedLocations();
  }

  Future<void> _shareMyLocation() async {
    setState(() => _isSharing = true);
    try {
      final permission = await Permission.location.request();
      if (permission != PermissionStatus.granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permission is required')),
          );
        }
        setState(() => _isSharing = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      String? name;
      String? status;

      final confirmed = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          final nameController = TextEditingController();
          String? selectedStatus;
          return StatefulBuilder(
            builder: (context, setState) {
              final bottomInset = MediaQuery.of(context).viewInsets.bottom;
              final screenHeight = MediaQuery.of(context).size.height;
              return AlertDialog(
                title: const Text('Share Your Status'),
                content: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: screenHeight * 0.6),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: bottomInset),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: 56,
                            child: TextField(
                              controller: nameController,
                              decoration: const InputDecoration(
                                labelText: 'Your Name',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text('How do you want to mark yourself?'),
                          const SizedBox(height: 12),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 12,
                            children: [
                              ChoiceChip(
                                label: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  child: Text('Safe'),
                                ),
                                selected: selectedStatus == 'safe',
                                onSelected: (_) => setState(() => selectedStatus = 'safe'),
                              ),
                              ChoiceChip(
                                label: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  child: Text('Requires Help'),
                                ),
                                selected: selectedStatus == 'help',
                                onSelected: (_) => setState(() => selectedStatus = 'help'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      if (nameController.text.trim().isEmpty || selectedStatus == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please fill all fields')),
                        );
                        return;
                      }
                      name = nameController.text.trim();
                      status = selectedStatus;
                      Navigator.of(context).pop(true);
                    },
                    child: const Text('Share'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancel'),
                  ),
                ],
              );
            },
          );
        },
      );

      if (confirmed != true || name == null || status == null) {
        setState(() => _isSharing = false);
        return;
      }

      setState(() {
        _currentPosition = position;
        _hasSharedLocation = true;
      });

      await SharedLocationService.shareMyLocation(position, status!, name!);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location shared successfully!')),
        );
      }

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
      setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mapController = MapController();

    return Scaffold(
      appBar: AppBar(title: const Text('People Nearby')),
      bottomNavigationBar: CommonBottomAppBar(
        currentIndex: 2, // People tab
        onTap: (index) {
          switch (index) {
            case 0: // Home
              Navigator.pushReplacementNamed(context, AppRoutes.homeDashboard);
              break;
            case 1: // Map
              Navigator.pushReplacementNamed(context, AppRoutes.interactiveMap);
              break;
            case 2: // Already on People
              break;
            case 3: // Settings
              // TODO: Add settings route
              break;
          }
        },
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
          final markers = <Marker>[
            for (final person in people)
              Marker(
                point: LatLng(person['latitude'], person['longitude']),
                width: 80,
                height: 80,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on,
                      color: switch (person['status']) {
                        'safe' => Colors.green,
                        'help' => Colors.red,
                        _ => Colors.blue,
                      },
                      size: 40,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 72,
                      child: Text(
                        person['name'] ?? '',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
          ];

          return SafeArea(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: _currentPosition != null && _hasSharedLocation
                    ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
                    : _center,
                initialZoom: 13.0,
                interactionOptions: const InteractionOptions(flags: InteractiveFlag.all),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: const ['a', 'b', 'c'],
                  userAgentPackageName: 'com.example.resqlink',
                ),
                MarkerLayer(markers: markers),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSharing ? null : _shareMyLocation,
        icon: _isSharing
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Icon(_hasSharedLocation ? Icons.my_location : Icons.share_location),
        label: Text(
          _isSharing
              ? 'Sharing...'
              : _hasSharedLocation
                  ? 'Update Location'
                  : 'Share My Location',
        ),
        backgroundColor: _hasSharedLocation ? Colors.green : null,
      ),
    );
  }
}
