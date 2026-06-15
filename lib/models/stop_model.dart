class StopModel {
  final String id;
  final String name;
  final String? code;
  final double latitude;
  final double longitude;
  final String? address;
  final List<String> routes;
  final int? estimatedWaitTime;
  final bool isTerminal;
  final List<String> facilities;

  StopModel({
    required this.id,
    required this.name,
    this.code,
    required this.latitude,
    required this.longitude,
    this.address,
    this.routes = const [],
    this.estimatedWaitTime,
    this.isTerminal = false,
    this.facilities = const [],
  });

  factory StopModel.fromJson(Map<String, dynamic> json) {
    return StopModel(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      address: json['address'],
      routes: List<String>.from(json['routes'] ?? []),
      estimatedWaitTime: json['estimatedWaitTime'],
      isTerminal: json['isTerminal'] ?? false,
      facilities: List<String>.from(json['facilities'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'routes': routes,
      'estimatedWaitTime': estimatedWaitTime,
      'isTerminal': isTerminal,
      'facilities': facilities,
    };
  }
}

class NearbyStop {
  final StopModel stop;
  final double distance; // in km
  final int? minutesAway;

  NearbyStop({
    required this.stop,
    required this.distance,
    this.minutesAway,
  });
}