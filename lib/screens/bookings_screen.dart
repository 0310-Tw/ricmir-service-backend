import 'package:flutter/material.dart';
import '../models/booking_item.dart';
import '../services/api_service.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  final ApiService api = ApiService();
  late Future<List<BookingItem>> _bookingsFuture;

  @override
  void initState() {
    super.initState();
    _bookingsFuture = api.getBookings();
  }

  void _reload() {
    setState(() {
      _bookingsFuture = api.getBookings();
    });
  }

  Future<void> _cancelBooking(int bookingId) async {
    try {
      await api.cancelBooking(bookingId);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking cancelled')),
      );

      _reload();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<BookingItem>>(
        future: _bookingsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return ListView(
              children: [
                const SizedBox(height: 120),
                Center(child: Text('Error: ${snapshot.error}')),
              ],
            );
          }

          final bookings = snapshot.data ?? [];

          if (bookings.isEmpty) {
            return ListView(
              children: const [
                SizedBox(height: 120),
                Center(child: Text('No bookings found')),
              ],
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index];
              final canCancel = booking.statusName == 'Scheduled';

              return Card(
                child: ListTile(
                  title: Text(booking.serviceName),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Date: ${booking.bookingDate}'),
                      Text('Time: ${booking.bookingTime}'),
                      Text('Status: ${booking.statusName}'),
                      if ((booking.notes ?? '').isNotEmpty)
                        Text('Notes: ${booking.notes}'),
                    ],
                  ),
                  trailing: canCancel
                      ? TextButton(
                          onPressed: () => _cancelBooking(booking.id),
                          child: const Text('Cancel'),
                        )
                      : null,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
