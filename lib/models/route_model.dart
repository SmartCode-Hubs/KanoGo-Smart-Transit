class RouteModel {
  final String id;
  final String name;
  final String code;
  final String from;
  final String to;
  final List<String> stops;
  final List<StopTiming> timings;
  final double distance; // in km
  final int estimatedDuration; // in minutes
  final double baseFare;
  final bool isActive;
  final List<String> operatingHours;
  final List<int> operatingDays; // 0-6, Sunday=0

  RouteModel({
    required this.id,
    required this.name,
    required this.code,
    required this.from,
    required this.to,
    required this.stops,
    required this.timings,
    required this.distance,
    required this.estimatedDuration,
    required this.baseFare,
    this.isActive = true,
    this.operatingHours = const [],
    this.operatingDays = const [0, 1, 2, 3, 4, 5, 6],
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      from: json['from'],
      to: json['to'],
      stops: List<String>.from(json['stops']),
      timings: (json['timings'] as List)
          .map((e) => StopTiming.fromJson(e))
          .toList(),
      distance: json['distance'].toDouble(),
      estimatedDuration: json['estimatedDuration'],
      baseFare: json['baseFare'].toDouble(),
      isActive: json['isActive'] ?? true,
      operatingHours: List<String>.from(json['operatingHours'] ?? []),
      operatingDays: List<int>.from(
        json['operatingDays'] ?? [0, 1, 2, 3, 4, 5, 6],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'from': from,
      'to': to,
      'stops': stops,
      'timings': timings.map((e) => e.toJson()).toList(),
      'distance': distance,
      'estimatedDuration': estimatedDuration,
      'baseFare': baseFare,
      'isActive': isActive,
      'operatingHours': operatingHours,
      'operatingDays': operatingDays,
    };
  }
}

class StopTiming {
  final String stopId;
  final String stopName;
  final int arrivalOffset; // minutes from start
  final int? departureOffset;
  final double? distanceFromStart;

  StopTiming({
    required this.stopId,
    required this.stopName,
    required this.arrivalOffset,
    this.departureOffset,
    this.distanceFromStart,
  });

  factory StopTiming.fromJson(Map<String, dynamic> json) {
    return StopTiming(
      stopId: json['stopId'],
      stopName: json['stopName'],
      arrivalOffset: json['arrivalOffset'],
      departureOffset: json['departureOffset'],
      distanceFromStart: json['distanceFromStart']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stopId': stopId,
      'stopName': stopName,
      'arrivalOffset': arrivalOffset,
      'departureOffset': departureOffset,
      'distanceFromStart': distanceFromStart,
    };
  }
}

class RouteSchedule {
  final String routeId;
  final DateTime date;
  final List<ScheduleTrip> trips;

  RouteSchedule({
    required this.routeId,
    required this.date,
    required this.trips,
  });
}

class ScheduleTrip {
  final String tripId;
  final String busNumber;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final String status;
  final int availableSeats;

  ScheduleTrip({
    required this.tripId,
    required this.busNumber,
    required this.departureTime,
    required this.arrivalTime,
    required this.status,
    required this.availableSeats,
  });
}
