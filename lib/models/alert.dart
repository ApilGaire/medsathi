class AppAlert {
  final String id;
  final String title;
  final String body;
  final String type; // 'EMERGENCY', 'SYSTEM', 'EVENT'
  final DateTime timestamp;

  AppAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
  });

  factory AppAlert.fromJson(Map<String, dynamic> json) {
    return AppAlert(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      type: json['type'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
