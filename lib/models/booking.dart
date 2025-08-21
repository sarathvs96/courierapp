class Booking {
  final String senderName;
  final String senderPhone;
  final String senderAddress;
  final String receiverName;
  final String receiverPhone;
  final String receiverAddress;
  final double weightKg;
  final DateTime pickupDateTime;
  final double price;
  final String trackingNumber;

  Booking({
    required this.senderName,
    required this.senderPhone,
    required this.senderAddress,
    required this.receiverName,
    required this.receiverPhone,
    required this.receiverAddress,
    required this.weightKg,
    required this.pickupDateTime,
    required this.price,
    required this.trackingNumber,
  });

  Map<String, dynamic> toMap() => {
    'senderName': senderName,
    'senderPhone': senderPhone,
    'senderAddress': senderAddress,
    'receiverName': receiverName,
    'receiverPhone': receiverPhone,
    'receiverAddress': receiverAddress,
    'weightKg': weightKg,
    'pickupDateTime': pickupDateTime.toIso8601String(),
    'price': price,
    'trackingNumber': trackingNumber,
  };

  factory Booking.fromMap(Map map) => Booking(
    senderName: map['senderName'],
    senderPhone: map['senderPhone'],
    senderAddress: map['senderAddress'],
    receiverName: map['receiverName'],
    receiverPhone: map['receiverPhone'],
    receiverAddress: map['receiverAddress'],
    weightKg: (map['weightKg'] as num).toDouble(),
    pickupDateTime: DateTime.parse(map['pickupDateTime']),
    price: (map['price'] as num).toDouble(),
    trackingNumber: map['trackingNumber'],
  );
}
