import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/blood_request.dart';
import '../models/pharmacy_item.dart';
import '../models/alert.dart';

class SupabaseService extends ChangeNotifier {
  final SupabaseClient _client = Supabase.instance.client;

  List<BloodRequest> activeRequests = [];
  List<AppAlert> alerts = [];

  SupabaseService() {
    _initRealtimeListeners();
  }

  void _initRealtimeListeners() {
    // Scaffold real-time subscriber for Active Blood Requests
    _client.from('blood_requests').stream(primaryKey: ['id']).listen((data) {
      activeRequests = data.map((json) => BloodRequest.fromJson(json)).toList();
      notifyListeners();
    });

    // Scaffold real-time subscriber for Alerts
    _client.from('alerts').stream(primaryKey: ['id']).listen((data) {
      alerts = data.map((json) => AppAlert.fromJson(json)).toList();
      notifyListeners();
    });
  }

  Future<void> broadcastEmergencyRequest(String bloodType, double units, String reason) async {
    await _client.from('blood_requests').insert({
      'blood_type': bloodType,
      'units': units,
      'reason': reason,
      'status': 'CRITICAL',
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<PharmacyItem>> searchMeds(String query) async {
    final response = await _client.from('pharmacy_inventory')
        .select()
        .ilike('name', '%$query%')
        .order('distance_miles', ascending: true);
    
    return (response as List).map((i) => PharmacyItem.fromJson(i)).toList();
  }
}
