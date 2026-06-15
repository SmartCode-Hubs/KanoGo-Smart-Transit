import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'KanoGo';
  static const String rcNumber = 'RC 8803052';
  static const String version = '1.0.0';

  // API Endpoints
  static const String baseUrl = 'https://api.kanogo.com/v1';

  // Colors
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color accentAmber = Color(0xFFFFC107);
  static const Color accentBlue = Color(0xFF2196F3);

  // Bus Routes
  static const List<String> terminals = [
    'Terminus Bus Station',
    'Old Juth Station',
    'British Junction',
    'Old Airport',
    'Building Material',
    'Gyel',
    'Vom Junction',
  ];

  // Fare Constants
  static const double minFare = 50.0;
  static const double maxFare = 2000.0;
  static const int maxBookingMinutes = 30;
}

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String dashboard = '/dashboard';
  static const String busList = '/bus-list';
  static const String seatSelection = '/seat-selection';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String liveTracking = '/live-tracking';
  static const String routeDetails = '/route-details';
  static const String topup = '/topup';
  static const String paymentMethod = '/payment-method';
  static const String paymentSuccess = '/payment-success';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String admin = '/admin';
}
