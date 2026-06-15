import 'package:flutter/material.dart';

enum BusStatus { onTime, delayed, arrived, departed }

enum CrowdLevel { low, medium, high }

class BusModel {
  final String id;
  final String busNumber;
  final String routeId;
  final String driverName;
  final String driverPhone;
  final int capacity;
  int currentPassengers;
  final BusStatus status;
  final CrowdLevel crowdLevel;
  final DateTime departureTime;
  final DateTime? estimatedArrival;
  final String from;
  final String to;
  final double fare;
  final double? delayMinutes;
  final Map<String, bool> seats;

  BusModel({
    required this.id,
    required this.busNumber,
    required this.routeId,
    required this.driverName,
    required this.driverPhone,
    required this.capacity,
    required this.currentPassengers,
    required this.status,
    required this.crowdLevel,
    required this.departureTime,
    this.estimatedArrival,
    required this.from,
    required this.to,
    required this.fare,
    this.delayMinutes,
    required this.seats,
  });

  factory BusModel.fromJson(Map<String, dynamic> json) {
    return BusModel(
      id: json['id'],
      busNumber: json['busNumber'],
      routeId: json['routeId'],
      driverName: json['driverName'],
      driverPhone: json['driverPhone'],
      capacity: json['capacity'],
      currentPassengers: json['currentPassengers'],
      status: BusStatus.values[json['status'] ?? 0],
      crowdLevel: CrowdLevel.values[json['crowdLevel'] ?? 0],
      departureTime: DateTime.parse(json['departureTime']),
      estimatedArrival: json['estimatedArrival'] != null
          ? DateTime.parse(json['estimatedArrival'])
          : null,
      from: json['from'],
      to: json['to'],
      fare: json['fare'].toDouble(),
      delayMinutes: json['delayMinutes']?.toDouble(),
      seats: Map<String, bool>.from(json['seats'] ?? {}),
    );
  }

  int get availableSeats => capacity - currentPassengers;

  double get crowdPercentage => (currentPassengers / capacity) * 100;

  String get formattedDeparture {
    final hour = departureTime.hour;
    final minute = departureTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour;
    return '$displayHour:$minute $period';
  }

  Color get statusColor {
    switch (status) {
      case BusStatus.onTime:
        return Colors.green;
      case BusStatus.delayed:
        return Colors.orange;
      case BusStatus.arrived:
        return Colors.blue;
      case BusStatus.departed:
        return Colors.red;
    }
  }

  Color get crowdColor {
    switch (crowdLevel) {
      case CrowdLevel.low:
        return Colors.green;
      case CrowdLevel.medium:
        return Colors.orange;
      case CrowdLevel.high:
        return Colors.red;
    }
  }
}

class BusLocation {
  final String busId;
  final double latitude;
  final double longitude;
  final double speed;
  final DateTime timestamp;
  final String? nextStop;
  final int? minutesToNextStop;

  BusLocation({
    required this.busId,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.timestamp,
    this.nextStop,
    this.minutesToNextStop,
  });

  factory BusLocation.fromJson(Map<String, dynamic> json) {
    return BusLocation(
      busId: json['busId'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      speed: json['speed'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      nextStop: json['nextStop'],
      minutesToNextStop: json['minutesToNextStop'],
    );
  }
}
