import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../bus_model.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final Set<Marker> _markers = {};
  final List<BusModel> _activeBuses = [
    BusModel(
      id: '1',
      busNumber: 'M007',
      routeId: 'R1',
      driverName: 'Ali Musa',
      driverPhone: '08012345678',
      capacity: 40,
      currentPassengers: 15,
      status: BusStatus.onTime,
      crowdLevel: CrowdLevel.medium,
      departureTime: DateTime.now(),
      from: 'Terminus',
      to: 'Vom Junction',
      fare: 150,
      seats: {},
    ),
    BusModel(
      id: '2',
      busNumber: 'M032',
      routeId: 'R2',
      driverName: 'John Paul',
      driverPhone: '08011223344',
      capacity: 40,
      currentPassengers: 8,
      status: BusStatus.onTime,
      crowdLevel: CrowdLevel.low,
      departureTime: DateTime.now(),
      from: 'Airport',
      to: 'City Center',
      fare: 180,
      seats: {},
    ),
  ];

  final List<Stop> _routeStops = [
    Stop('Terminus', '8:30am', true),
    Stop('Old Juth', '8:33am', true),
    Stop('British Junction', '8:42am', true),
    Stop('Old Airport', '8:52am', false),
    Stop('Building Material', '9:05am', false),
    Stop('Gyel', '9:20am', false),
    Stop('Vom Junction', '9:35am', false),
  ];

  @override
  void initState() {
    super.initState();
    _addMarkers();
  }

  void _addMarkers() {
    _markers.add(
      Marker(
        markerId: MarkerId('current_location'),
        position: LatLng(12.002, 8.592),
        infoWindow: InfoWindow(title: 'Current Location'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
    );

    _markers.add(
      Marker(
        markerId: MarkerId('destination'),
        position: LatLng(12.022, 8.522),
        infoWindow: InfoWindow(title: 'Destination'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Tracking')),
      body: Column(
        children: [
          // Map View
          Expanded(
            flex: 2,
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(12.002, 8.592),
                zoom: 12,
              ),
              markers: _markers,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              trafficEnabled: true,
            ),
          ),

          // Bus Info
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Active Buses',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _activeBuses.length,
                    itemBuilder: (context, index) {
                      final bus = _activeBuses[index];
                      return Container(
                        width: 160,
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bus ${bus.busNumber}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('${bus.from} → ${bus.to}'),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: bus.statusColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  bus.status.toString().split('.').last,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: bus.statusColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // Route Stops
                const Text(
                  'Route Stops',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _routeStops.length,
                    itemBuilder: (context, index) {
                      final stop = _routeStops[index];
                      return Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 8),
                        child: Column(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: stop.isPassed
                                    ? Colors.green
                                    : Colors.grey.shade400,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: 40,
                              color: index < _routeStops.length - 1
                                  ? (stop.isPassed
                                        ? Colors.green
                                        : Colors.grey.shade400)
                                  : Colors.transparent,
                            ),
                            Text(
                              stop.name,
                              style: const TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                            Text(
                              stop.time,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Stop {
  final String name;
  final String time;
  final bool isPassed;

  Stop(this.name, this.time, this.isPassed);
}
