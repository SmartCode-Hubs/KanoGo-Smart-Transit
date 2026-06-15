import '../bus_model.dart';
import '../stop_model.dart';

class TrackingService {
  static final TrackingService _instance = TrackingService._internal();
  factory TrackingService() => _instance;
  TrackingService._internal();

  Future<BusLocation?> getBusLocation(String busId) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock location
    return BusLocation(
      busId: busId,
      latitude: 12.002,
      longitude: 8.592,
      speed: 35.5,
      timestamp: DateTime.now(),
      nextStop: 'British Junction',
      minutesToNextStop: 5,
    );
  }

  Future<List<BusLocation>> getAllActiveBuses() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
      BusLocation(
        busId: 'M007',
        latitude: 12.002,
        longitude: 8.592,
        speed: 35.5,
        timestamp: DateTime.now(),
        nextStop: 'British Junction',
        minutesToNextStop: 5,
      ),
      BusLocation(
        busId: 'M025',
        latitude: 12.022,
        longitude: 8.522,
        speed: 28.0,
        timestamp: DateTime.now(),
        nextStop: 'Old Airport',
        minutesToNextStop: 8,
      ),
    ];
  }

  Future<List<NearbyStop>> getNearbyStops(
    double lat,
    double lng, {
    double radius = 2.0,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
      NearbyStop(
        stop: StopModel(
          id: '1',
          name: 'Terminus Bus Station',
          latitude: 12.002,
          longitude: 8.592,
          address: 'Terminus Road',
          routes: ['R1', 'R2', 'R3'],
          isTerminal: true,
        ),
        distance: 0.3,
        minutesAway: 4,
      ),
      NearbyStop(
        stop: StopModel(
          id: '2',
          name: 'British Junction',
          latitude: 12.012,
          longitude: 8.572,
          address: 'British Road',
          routes: ['R1', 'R3'],
        ),
        distance: 1.2,
        minutesAway: 15,
      ),
    ];
  }

  Stream<BusLocation> trackBusRealtime(String busId) {
    // Simulate realtime updates
    return Stream.periodic(const Duration(seconds: 5), (count) {
      return BusLocation(
        busId: busId,
        latitude: 12.002 + (count * 0.001),
        longitude: 8.592 - (count * 0.001),
        speed: 35.0 + (count % 10),
        timestamp: DateTime.now(),
        nextStop: 'British Junction',
        minutesToNextStop: 5 - count ~/ 2,
      );
    }).takeWhile((location) => (location.minutesToNextStop ?? 0) > 0);
  }

  Future<Map<String, dynamic>> getRouteOptimization(
    String from,
    String to,
  ) async {
    // Simulate route optimization
    await Future.delayed(const Duration(seconds: 1));

    return {
      'route': [
        'Terminus',
        'Old Juth',
        'British Junction',
        'Old Airport',
        'Gyel',
      ],
      'duration': 45,
      'distance': 12.5,
      'fare': 150,
      'alternatives': [
        {'duration': 52, 'distance': 14.2, 'fare': 180},
        {'duration': 38, 'distance': 11.8, 'fare': 200},
      ],
    };
  }
}
