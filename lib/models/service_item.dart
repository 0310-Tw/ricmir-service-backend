class ServiceItem {
  final int id;
  final String name;
  final String description;
  final double price;
  final int estimatedDurationMinutes;
  final bool isAvailable;

  ServiceItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.estimatedDurationMinutes,
    required this.isAvailable,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      estimatedDurationMinutes: json['estimated_duration_minutes'] ?? 0,
      isAvailable: json['is_available'] == 1 || json['is_available'] == true,
    );
  }
}