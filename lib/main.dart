
import 'package:flutter/material.dart';
import 'base/bottom_nav_bar.dart';
import 'screens/all_tickets.dart';
import 'utils/app_routes.dart';
import 'screens/all_hotels.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BottomNavBar(),
      routes: {
        AppRoutes.allTickets: (context) =>
        const AllTickets(),

        AppRoutes.allHotels: (context) =>
        const AllHotels(),
      },
    );
  }
}
