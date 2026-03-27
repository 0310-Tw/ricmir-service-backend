import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_item.dart';
import '../models/booking_item.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api';

  Future<List<ServiceItem>> getServices() async {
    final response = await http.get(Uri.parse('$baseUrl/services'));
    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List items = data['data'];
      return items.map((e) => ServiceItem.fromJson(e)).toList();
    } else {
      throw Exception(data['message'] ?? 'Failed to load services');
    }
  }

  Future<ServiceItem> createService({
    required String name,
    required String description,
    required double price,
    required int estimatedDurationMinutes,
    required bool isAvailable,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/services'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'description': description,
        'price': price,
        'estimated_duration_minutes': estimatedDurationMinutes,
        'is_available': isAvailable,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201) {
      return ServiceItem.fromJson(data['data']);
    } else {
      throw Exception(data['message'] ?? 'Failed to create service');
    }
  }

  Future<ServiceItem> updateService({
    required int id,
    required String name,
    required String description,
    required double price,
    required int estimatedDurationMinutes,
    required bool isAvailable,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/services/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'description': description,
        'price': price,
        'estimated_duration_minutes': estimatedDurationMinutes,
        'is_available': isAvailable,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return ServiceItem.fromJson(data['data']);
    } else {
      throw Exception(data['message'] ?? 'Failed to update service');
    }
  }

  Future<void> deleteService(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/services/$id'));
    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['message'] ?? 'Failed to delete service');
    }
  }

  Future<List<BookingItem>> getBookings() async {
    final response = await http.get(Uri.parse('$baseUrl/bookings'));
    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List items = data['data'];
      return items.map((e) => BookingItem.fromJson(e)).toList();
    } else {
      throw Exception(data['message'] ?? 'Failed to load bookings');
    }
  }

  Future<BookingItem> createBooking({
    required int serviceId,
    required String bookingDate,
    required String bookingTime,
    String? notes,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/bookings'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'service_id': serviceId,
        'booking_date': bookingDate,
        'booking_time': bookingTime,
        'notes': notes,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201) {
      return BookingItem.fromJson(data['data']);
    } else {
      throw Exception(data['message'] ?? 'Failed to create booking');
    }
  }

  Future<BookingItem> updateBookingStatus({
    required int bookingId,
    required int statusId,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/bookings/$bookingId/status'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'status_id': statusId}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return BookingItem.fromJson(data['data']);
    } else {
      throw Exception(data['message'] ?? 'Failed to update booking status');
    }
  }

  Future<void> cancelBooking(int bookingId) async {
    final response = await http.put(Uri.parse('$baseUrl/bookings/$bookingId/cancel'));
    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['message'] ?? 'Failed to cancel booking');
    }
  }
}