import 'dart:math';
import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../services/storage_service.dart';

class BookingViewModel extends ChangeNotifier {
  final StorageService _storage;
  BookingViewModel(this._storage);

  final formKey = GlobalKey<FormState>();

  String senderName = '';
  String senderPhone = '';
  String senderAddress = '';
  String receiverName = '';
  String receiverPhone = '';
  String receiverAddress = '';
  double weightKg = 0.0;
  DateTime? pickupDateTime;

  double get price => (weightKg) * 10.0;

  String _generateTracking() {
    final r = Random();
    return 'TRK${1000 + r.nextInt(9000)}';
  }

  String? validateRequired(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? validatePhone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final reg = RegExp(r'^\+?\d{10,15}$');
    if (!reg.hasMatch(v.trim())) return 'Enter a valid phone number';
    return null;
  }

  String? validateWeight(String? v) {
    if (v == null || v.isEmpty) return 'Required';
    final d = double.tryParse(v);
    if (d == null || d <= 0) return 'Enter a valid weight';
    return null;
  }

  Future<Booking?> submit(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false) || pickupDateTime == null) {
      return null;
    }
    formKey.currentState!.save();

    final booking = Booking(
      senderName: senderName,
      senderPhone: senderPhone,
      senderAddress: senderAddress,
      receiverName: receiverName,
      receiverPhone: receiverPhone,
      receiverAddress: receiverAddress,
      weightKg: weightKg,
      pickupDateTime: pickupDateTime!,
      price: price,
      trackingNumber: _generateTracking(),
    );

    await _storage.addBooking(booking.toMap());
    notifyListeners();
    return booking;
  }

  List<Booking> getRecentBookings() {
    return _storage.getBookings().map((e) => Booking.fromMap(e)).toList();
  }
}
