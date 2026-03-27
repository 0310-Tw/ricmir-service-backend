class BookingItem {
  final int id;
  final int userId;
  final int serviceId;
  final String serviceName;
  final String bookingDate;
  final String bookingTime;
  final String? notes;
  final String statusName;

  BookingItem({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.serviceName,
    required this.bookingDate,
    required this.bookingTime,
    required this.notes,
    required this.statusName,
  });

  factory BookingItem.fromJson(Map<String, dynamic> json) {
    return BookingItem(
      id: json['id'],
      userId: json['user_id'],
      serviceId: json['service_id'],
      serviceName: json['service_name'] ?? '',
      bookingDate: json['booking_date'].toString(),
      bookingTime: json['booking_time'].toString(),
      notes: json['notes'],
      statusName: json['status_name'] ?? '',
    );
  }
}