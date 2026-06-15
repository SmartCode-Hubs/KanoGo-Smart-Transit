import '../bus_model.dart';
import '../booking_model.dart';

class BookingService {
  static final BookingService _instance = BookingService._internal();
  factory BookingService() => _instance;
  BookingService._internal();

  Future<List<BusModel>> getAvailableBuses({
    required String from,
    required String to,
    DateTime? date,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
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
        departureTime: DateTime.now().add(const Duration(hours: 1)),
        from: from,
        to: to,
        fare: 150,
        seats: {},
      ),
      BusModel(
        id: '2',
        busNumber: 'M025',
        routeId: 'R2',
        driverName: 'Musa Adamu',
        driverPhone: '08087654321',
        capacity: 40,
        currentPassengers: 32,
        status: BusStatus.delayed,
        crowdLevel: CrowdLevel.high,
        departureTime: DateTime.now().add(const Duration(hours: 2)),
        from: from,
        to: to,
        fare: 200,
        delayMinutes: 5,
        seats: {},
      ),
    ];
  }

  Future<BookingModel> createBooking({
    required String userId,
    required String busId,
    required List<String> seats,
    required double totalAmount,
    required PassengerDetails passenger,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Mock booking
    return BookingModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      busId: busId,
      busNumber: 'M007',
      from: passenger.name,
      to: passenger.name,
      departureTime: DateTime.now().add(const Duration(hours: 1)),
      bookingTime: DateTime.now(),
      seatNumbers: seats,
      fare: totalAmount / seats.length,
      totalAmount: totalAmount,
      status: BookingStatus.confirmed,
      qrCode: 'KANOGO:${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  Future<List<BookingModel>> getUserBookings(String userId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
      BookingModel(
        id: '1',
        userId: userId,
        busId: '1',
        busNumber: 'M007',
        from: 'Terminus',
        to: 'Vom Junction',
        departureTime: DateTime.now().add(const Duration(days: 1)),
        bookingTime: DateTime.now(),
        seatNumbers: ['A12', 'A13'],
        fare: 150,
        totalAmount: 300,
        status: BookingStatus.confirmed,
        qrCode: 'QR123456',
      ),
    ];
  }

  Future<bool> cancelBooking(String bookingId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<BookingModel?> getBookingDetails(String bookingId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return null;
  }
}
