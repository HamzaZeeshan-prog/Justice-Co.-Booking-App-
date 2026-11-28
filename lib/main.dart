import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const JusticeCoBookingApp());
}

class JusticeCoBookingApp extends StatelessWidget {
  const JusticeCoBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Justice & Co. Booking',
      debugShowCheckedModeBanner: false,
    theme: ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF102A43),
  ),
),
      home: const HomeScreen(),
    );
  }
}