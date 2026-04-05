class BloodRequest {
  final String id;
  final String hospitalName;
  final String bloodType;
  final double distanceKm;
  final String status;
  final String patientId;
  final DateTime createdAt;

  BloodRequest({
    required this.id,
    required this.hospitalName,
    required this.bloodType,
    required this.distanceKm,
    required this.status,
    required this.patientId,
    required this.createdAt,
  });

  factory BloodRequest.fromJson(Map<String, dynamic> json) {
    return BloodRequest(
      id: json['id'],
      hospitalName: json['hospital_name'],
      bloodType: json['blood_type'],
      distanceKm: (json['distance_km'] as num).toDouble(),
      status: json['status'],
      patientId: json['patient_id'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hospital_name': hospitalName,
      'blood_type': bloodType,
      'distance_km': distanceKm,
      'status': status,
      'patient_id': patientId,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
