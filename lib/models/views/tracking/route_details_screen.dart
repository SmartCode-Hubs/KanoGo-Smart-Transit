import 'package:flutter/material.dart';
import '../../route_model.dart' as route;
import '../../utils/constants.dart';
import '../../widgets/timeline_widget.dart' as timeline;

class RouteDetailsScreen extends StatefulWidget {
  const RouteDetailsScreen({super.key});

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  final route.RouteModel _route = route.RouteModel(
    id: 'R1',
    name: 'Terminus - Vom Junction',
    code: 'TV1',
    from: 'Terminus Bus Station',
    to: 'Vom Junction',
    stops: [
      'Terminus Bus Station',
      'Old Juth Station',
      'British Junction',
      'Old Airport',
      'Building Material',
      'Gyel',
      'Vom Junction',
    ],
    timings: [
      route.StopTiming(stopId: '1', stopName: 'Terminus', arrivalOffset: 0),
      route.StopTiming(stopId: '2', stopName: 'Old Juth', arrivalOffset: 3),
      route.StopTiming(
        stopId: '3',
        stopName: 'British Junction',
        arrivalOffset: 12,
      ),
      route.StopTiming(stopId: '4', stopName: 'Old Airport', arrivalOffset: 22),
      route.StopTiming(
        stopId: '5',
        stopName: 'Building Material',
        arrivalOffset: 35,
      ),
      route.StopTiming(stopId: '6', stopName: 'Gyel', arrivalOffset: 50),
      route.StopTiming(
        stopId: '7',
        stopName: 'Vom Junction',
        arrivalOffset: 65,
      ),
    ],
    distance: 18.5,
    estimatedDuration: 65,
    baseFare: 150,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_route.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Route Map Preview
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://maps.googleapis.com/maps/api/staticmap?center=12.002,8.592&zoom=12&size=600x200&key=YOUR_API_KEY',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Route Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.timer,
                                color: AppConstants.primaryGreen,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_route.estimatedDuration} mins',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Duration',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.route,
                                color: AppConstants.primaryGreen,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_route.distance} km',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Distance',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.attach_money,
                                color: AppConstants.primaryGreen,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '₦${_route.baseFare}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Base Fare',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Route Timeline
            const Text(
              'Route Stops',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            timeline.TimelineWidget(
              stops: _route.stops,
              timings: _route.timings
                  .map(
                    (t) => timeline.StopTiming(
                      stopId: t.stopId,
                      stopName: t.stopName,
                      arrivalOffset: t.arrivalOffset,
                    ),
                  )
                  .toList(),
              currentStop: 'British Junction',
            ),
            const SizedBox(height: 20),

            // Schedule
            const Text(
              'Schedule',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _buildScheduleCard('First Bus', '5:30 AM'),
            _buildScheduleCard('Last Bus', '10:00 PM'),
            _buildScheduleCard('Frequency', 'Every 15-20 mins'),
            const SizedBox(height: 20),

            // Operating Days
            const Text(
              'Operating Days',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((
                day,
              ) {
                final isOperating = day != 'Sun'; // Sunday closed
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isOperating
                          ? AppConstants.primaryGreen.withOpacity(0.1)
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(
                          day.substring(0, 1),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isOperating
                                ? AppConstants.primaryGreen
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Book Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.busList);
                },
                child: const Text('Book This Route'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleCard(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
