import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/bus_model.dart';
import 'models/providers/theme_provider.dart';
import 'models/utils/constants.dart';
import 'models/utils/themes.dart';
import 'models/views/admin/admin_dashboard_screen.dart';
import 'models/views/auth/forgot_password_screen.dart';
import 'models/views/auth/login_screen.dart';
import 'models/views/auth/otp_verification_screen.dart';
import 'models/views/auth/register_screen.dart';
import 'models/views/booking/booking_confirmation_screen.dart';
import 'models/views/booking/bus_list_screen.dart';
import 'models/views/booking/seat_selection_screen.dart';
import 'models/views/dashboard/dashboard_screen.dart';
import 'models/views/onboarding/onboarding_screen.dart';
import 'models/views/payment/payment_method_screen.dart';
import 'models/views/payment/payment_success_screen.dart';
import 'models/views/payment/topup_screen.dart';
import 'models/views/profile/edit_profile_screen.dart';
import 'models/views/profile/profile_screen.dart';
import 'models/views/profile/settings_screen.dart';
import 'models/views/splash/splash_screen.dart';
import 'models/views/tracking/live_tracking_screen.dart';
import 'models/views/tracking/route_details_screen.dart';

class KanoGoApp extends StatelessWidget {
  const KanoGoApp({super.key});

  static final Map<String, WidgetBuilder> _routes = {
    AppRoutes.splash: (context) => const SplashScreen(),
    AppRoutes.onboarding: (context) => const OnboardingScreen(),
    AppRoutes.login: (context) => const LoginScreen(),
    AppRoutes.register: (context) => const RegisterScreen(),
    AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
    AppRoutes.otpVerification: (context) => const OTPVerificationScreen(),
    AppRoutes.dashboard: (context) => const DashboardScreen(),
    AppRoutes.busList: (context) => const BusListScreen(),
    AppRoutes.bookingConfirmation: (context) =>
        const BookingConfirmationScreen(),
    AppRoutes.liveTracking: (context) => const LiveTrackingScreen(),
    AppRoutes.routeDetails: (context) => const RouteDetailsScreen(),
    AppRoutes.topup: (context) => const TopUpScreen(),
    AppRoutes.paymentMethod: (context) => const PaymentMethodScreen(),
    AppRoutes.paymentSuccess: (context) => const PaymentSuccessScreen(),
    AppRoutes.profile: (context) => const ProfileScreen(),
    AppRoutes.editProfile: (context) => const EditProfileScreen(),
    AppRoutes.settings: (context) => const SettingsScreen(),
    AppRoutes.admin: (context) => const AdminDashboardScreen(),
  };

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      navigatorKey: KanoGoRouter.navigatorKey,
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      initialRoute: AppRoutes.splash,
      routes: _routes,
      navigatorObservers: [RouteObserverService.routeObserver],
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.seatSelection) {
          final bus = settings.arguments;
          if (bus is! BusModel) {
            return MaterialPageRoute(
              builder: (context) => const _RouteErrorScreen(
                message: 'Seat selection requires a valid bus.',
              ),
            );
          }

          return MaterialPageRoute(
            builder: (context) => SeatSelectionScreen(bus: bus),
          );
        }

        return null;
      },
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: mediaQuery.textScaler.clamp(
              minScaleFactor: 0.9,
              maxScaleFactor: 1.15,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Error')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 56, color: Colors.orange),
                const SizedBox(height: 16),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.dashboard,
                  ),
                  child: const Text('Back to dashboard'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RouteObserverService {
  static final RouteObserver<ModalRoute<void>> routeObserver =
      RouteObserver<ModalRoute<void>>();
}

class KanoGoRouter {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<void> navigateTo(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  static Future<void> navigateToReplacement(
    String routeName, {
    Object? arguments,
  }) {
    return navigatorKey.currentState!.pushReplacementNamed(
      routeName,
      arguments: arguments,
    );
  }

  static void goBack() {
    return navigatorKey.currentState!.pop();
  }

  static void goBackWithResult(dynamic result) {
    return navigatorKey.currentState!.pop(result);
  }
}
