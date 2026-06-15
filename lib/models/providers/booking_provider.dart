import 'package:flutter/material.dart';
import '../bus_model.dart';
import '../booking_model.dart';
import '../services/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  final BookingService _bookingService = BookingService();

  List<BusModel> _availableBuses = [];
  List<BookingModel> _upcomingBookings = [];
  List<BookingModel> _pastBookings = [];
  BookingModel? _selectedBooking;
  bool _isLoading = false;
  String? _error;

  List<BusModel> get availableBuses => _availableBuses;
  List<BookingModel> get upcomingBookings => _upcomingBookings;
  List<BookingModel> get pastBookings => _pastBookings;
  BookingModel? get selectedBooking => _selectedBooking;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> searchBuses({
    required String from,
    required String to,
    DateTime? date,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _availableBuses = await _bookingService.getAvailableBuses(
        from: from,
        to: to,
        date: date,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<BookingModel?> createBooking({
    required String userId,
    required String busId,
    required List<String> seats,
    required double totalAmount,
    required PassengerDetails passenger,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final booking = await _bookingService.createBooking(
        userId: userId,
        busId: busId,
        seats: seats,
        totalAmount: totalAmount,
        passenger: passenger,
      );

      await loadUserBookings(userId);
      return booking;
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserBookings(String userId) async {
    try {
      final bookings = await _bookingService.getUserBookings(userId);

      final now = DateTime.now();
      _upcomingBookings = bookings
          .where(
            (b) =>
                b.departureTime.isAfter(now) &&
                b.status != BookingStatus.cancelled,
          )
          .toList();
      _pastBookings = bookings
          .where(
            (b) =>
                b.departureTime.isBefore(now) ||
                b.status == BookingStatus.completed,
          )
          .toList();

      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _bookingService.cancelBooking(bookingId);
      if (success) {
        _upcomingBookings.removeWhere((b) => b.id == bookingId);
      }
      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectBooking(String bookingId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedBooking = await _bookingService.getBookingDetails(bookingId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSelection() {
    _selectedBooking = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
