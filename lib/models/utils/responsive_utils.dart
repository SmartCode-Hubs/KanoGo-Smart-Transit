import 'package:flutter/material.dart';

/// Responsive utilities for adaptive UI design
class ResponsiveUtils {
  /// Device breakpoints
  static const double mobileMax = 600;
  static const double tabletMax = 900;
  static const double desktopMin = 900;

  /// Get responsive padding based on screen size
  static EdgeInsets responsivePadding(
    BuildContext context, {
    double mobile = 16,
    double tablet = 24,
    double desktop = 32,
  }) {
    return EdgeInsets.all(
      getResponsiveValue(
        context,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ),
    );
  }

  /// Get responsive value based on device type
  static double getResponsiveValue(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    tablet ??= mobile;
    desktop ??= tablet;

    final width = MediaQuery.of(context).size.width;
    if (width < mobileMax) return mobile;
    if (width < tabletMax) return tablet;
    return desktop;
  }

  /// Check if device is mobile
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileMax;

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileMax && width < tabletMax;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopMin;

  /// Get responsive font size
  static double responsiveFontSize(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return getResponsiveValue(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.1,
      desktop: desktop ?? mobile * 1.2,
    );
  }

  /// Get screen width
  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Get screen height
  static double getScreenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Get device safe padding
  static EdgeInsets getSafePadding(BuildContext context) =>
      MediaQuery.of(context).padding;

  /// Get device view insets (keyboard height, etc.)
  static EdgeInsets getViewInsets(BuildContext context) =>
      MediaQuery.of(context).viewInsets;
}

/// App Spacing system - consistent spacing throughout the app
class AppSpacing {
  // Extra small spacing
  static const double xs = 4;
  static const double sm = 8;

  // Small spacing
  static const double md = 12;
  static const double lg = 16;

  // Medium spacing
  static const double xl = 20;
  static const double xxl = 24;

  // Large spacing
  static const double xxxl = 32;
  static const double huge = 48;
}

/// App Border Radius
class AppBorderRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double full = 999;

  static BorderRadius allSmall() => BorderRadius.circular(sm);
  static BorderRadius allMedium() => BorderRadius.circular(md);
  static BorderRadius allLarge() => BorderRadius.circular(lg);
  static BorderRadius topLeft() =>
      const BorderRadius.only(topLeft: Radius.circular(lg));
  static BorderRadius topRight() =>
      const BorderRadius.only(topRight: Radius.circular(lg));
  static BorderRadius topBoth() => const BorderRadius.only(
    topLeft: Radius.circular(lg),
    topRight: Radius.circular(lg),
  );
  static BorderRadius bottomBoth() => const BorderRadius.only(
    bottomLeft: Radius.circular(lg),
    bottomRight: Radius.circular(lg),
  );
}

/// App shadows for elevation
class AppShadow {
  static BoxShadow small({Color? color, double opacity = 0.1}) {
    return BoxShadow(
      color: (color ?? Colors.black).withOpacity(opacity),
      blurRadius: 8,
      offset: const Offset(0, 2),
    );
  }

  static BoxShadow medium({Color? color, double opacity = 0.15}) {
    return BoxShadow(
      color: (color ?? Colors.black).withOpacity(opacity),
      blurRadius: 16,
      offset: const Offset(0, 4),
    );
  }

  static BoxShadow large({Color? color, double opacity = 0.2}) {
    return BoxShadow(
      color: (color ?? Colors.black).withOpacity(opacity),
      blurRadius: 24,
      offset: const Offset(0, 8),
    );
  }

  static List<BoxShadow> smallList({Color? color, double opacity = 0.1}) {
    return [small(color: color, opacity: opacity)];
  }

  static List<BoxShadow> mediumList({Color? color, double opacity = 0.15}) {
    return [medium(color: color, opacity: opacity)];
  }

  static List<BoxShadow> largeList({Color? color, double opacity = 0.2}) {
    return [large(color: color, opacity: opacity)];
  }
}

/// App typography sizes and weights
class AppTypography {
  // Display styles
  static const double displayLarge = 32;
  static const double displayMedium = 28;
  static const double displaySmall = 24;

  // Headline styles
  static const double headlineLarge = 24;
  static const double headlineMedium = 20;
  static const double headlineSmall = 18;

  // Title styles
  static const double titleLarge = 18;
  static const double titleMedium = 16;
  static const double titleSmall = 14;

  // Body styles
  static const double bodyLarge = 16;
  static const double bodyMedium = 14;
  static const double bodySmall = 12;

  // Label styles
  static const double labelLarge = 14;
  static const double labelMedium = 12;
  static const double labelSmall = 11;

  // Font weights
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}
