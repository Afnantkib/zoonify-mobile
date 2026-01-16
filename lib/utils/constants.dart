import 'package:flutter/material.dart';

/// App-wide constants
class AppConstants {
  // Categories
  static const List<Map<String, dynamic>> categories = [
    {'name': 'Plumber', 'icon': Icons.plumbing},
    {'name': 'Electrician', 'icon': Icons.electrical_services},
    {'name': 'Doctor', 'icon': Icons.medical_services},
    {'name': 'Restaurant', 'icon': Icons.restaurant},
    {'name': 'Salon', 'icon': Icons.content_cut},
    {'name': 'Mechanic', 'icon': Icons.car_repair},
  ];

  // Time slots for booking
  static const List<String> timeSlots = [
    '9:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '1:00 PM',
    '2:00 PM',
    '3:00 PM',
    '4:00 PM',
    '5:00 PM',
    '6:00 PM',
  ];

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;

  // Colors (Material 3 will override these)
  static const Color primaryColor = Color(0xFF6750A4);
  static const Color secondaryColor = Color(0xFF625B71);
}
