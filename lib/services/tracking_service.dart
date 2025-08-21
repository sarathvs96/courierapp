import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class TrackingService {
  Future<Map<String, dynamic>?> getStatus(String trackingNumber) async {
    final jsonStr = await rootBundle.loadString('assets/tracking_status.json');
    final data = json.decode(jsonStr) as Map<String, dynamic>;
    if (data.containsKey(trackingNumber)) {
      return data[trackingNumber] as Map<String, dynamic>;
    }
    return null;
  }
}
