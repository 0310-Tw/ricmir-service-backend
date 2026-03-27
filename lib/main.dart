import 'package:flutter/material.dart';
import 'screens/services_screen.dart';
import 'screens/bookings_screen.dart';
import 'screens/admin_services_screen.dart';

void main() {
  runApp(const CommunityServiceBookingApp());
}

class CommunityServiceBookingApp extends StatelessWidget {
  const CommunityServiceBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Community Service Booking',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final pages = const [
    ServicesScreen(),
    BookingsScreen(),
    AdminServicesScreen(),
  ];

  final titles = const [
    'Services',
    'My Bookings',
    'Admin Services',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[currentIndex]),
      ),
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (value) {
          setState(() => currentIndex = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_repair_service),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.admin_panel_settings),
            label: 'Admin',
          ),
        ],
      ),
    );
  }
}