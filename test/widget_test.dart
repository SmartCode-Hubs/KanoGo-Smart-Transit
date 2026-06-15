import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:kanogo/app.dart';
import 'package:kanogo/models/providers/auth_provider.dart';
import 'package:kanogo/models/providers/booking_provider.dart';
import 'package:kanogo/models/providers/theme_provider.dart';

void main() {
  testWidgets('KanoGo app boots', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => BookingProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const KanoGoApp(),
      ),
    );

    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
