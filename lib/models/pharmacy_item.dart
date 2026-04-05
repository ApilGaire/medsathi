class PharmacyItem {
  final String id;
  final String name;
  final String pharmacyName;
  final double distanceMiles;
  final String status;
  final double price;
  final bool isOpen;

  PharmacyItem({
    required this.id,
    required this.name,
    required this.pharmacyName,
    required this.distanceMiles,
    required this.status,
    required this.price,
    required this.isOpen,
  });

  factory PharmacyItem.fromJson(Map<String, dynamic> json) {
    return PharmacyItem(
      id: json['id'],
      name: json['name'],
      pharmacyName: json['pharmacy_name'],
      distanceMiles: (json['distance_miles'] as num).toDouble(),
      status: json['status'],
      price: (json['price'] as num).toDouble(),
      isOpen: json['is_open'] ?? true,
    );
  }
}
