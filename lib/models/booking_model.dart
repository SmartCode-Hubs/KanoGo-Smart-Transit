enum BookingStatus { pending, confirmed, cancelled, completed }

class BookingModel {
  final String id;
  final String userId;
  final String busId;
  final String busNumber;
  final String from;
  final String to;
  final DateTime departureTime;
  final DateTime bookingTime;
  final List<String> seatNumbers;
  final double fare;
  final double totalAmount;
  final BookingStatus status;
  final String? qrCode;
  
  BookingModel({
    required this.id,
    required this.userId,
    required this.busId,
    required this.busNumber,
    required this.from,
    required this.to,
    required this.departureTime,
    required this.bookingTime,
    required this.seatNumbers,
    required this.fare,
    required this.totalAmount,
    required this.status,
    this.qrCode,
  });
  
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      userId: json['userId'],
      busId: json['busId'],
      busNumber: json['busNumber'],
      from: json['from'],
      to: json['to'],
      departureTime: DateTime.parse(json['departureTime']),
      bookingTime: DateTime.parse(json['bookingTime']),
      seatNumbers: List<String>.from(json['seatNumbers']),
      fare: json['fare'].toDouble(),
      totalAmount: json['totalAmount'].toDouble(),
      status: BookingStatus.values[json['status'] ?? 0],
      qrCode: json['qrCode'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'busId': busId,
      'busNumber': busNumber,
      'from': from,
      'to': to,
      'departureTime': departureTime.toIso8601String(),
      'bookingTime': bookingTime.toIso8601String(),
      'seatNumbers': seatNumbers,
      'fare': fare,
      'totalAmount': totalAmount,
      'status': status.index,
      'qrCode': qrCode,
    };
  }
  
  bool get canCancel {
    final now = DateTime.now();
    final difference = departureTime.difference(now);
    return difference.inMinutes > 30 && status == BookingStatus.confirmed;
  }
}

class PassengerDetails {
  final String name;
  final String email;
  final String phone;
  final String? idNumber;
  
  PassengerDetails({
    required this.name,
    required this.email,
    required this.phone,
    this.idNumber,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'idNumber': idNumber,
    };
  }
}