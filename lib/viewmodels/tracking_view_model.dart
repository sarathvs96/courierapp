import 'package:flutter/material.dart';
import '../services/tracking_service.dart';

class TrackingViewModel extends ChangeNotifier {
  final TrackingService _service;
  TrackingViewModel(this._service);

  final formKey = GlobalKey<FormState>();
  String trackingNumber = '';
  Map<String, dynamic>? status;

  String? validateTracking(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Enter tracking number' : null;

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    formKey.currentState!.save();
    status = await _service.getStatus(trackingNumber.trim());
    notifyListeners();
  }
}
