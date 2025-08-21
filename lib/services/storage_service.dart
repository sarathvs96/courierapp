import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static const _bookingsBox = 'bookings';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_bookingsBox);
  }

  Future<void> addBooking(Map<String, dynamic> booking) async {
    final box = Hive.box(_bookingsBox);
    await box.add(booking);
  }

  List<Map> getBookings() {
    final box = Hive.box(_bookingsBox);
    return box.values.cast<Map>().toList().reversed.toList();
  }
}
