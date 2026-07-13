class Booking {
  final String homestayName;
  final String guestName;
  final String phone;
  final DateTime checkIn;
  final DateTime checkOut;
  final int totalPrice;
  final String status;

  Booking({
    required this.homestayName,
    required this.guestName,
    required this.phone,
    required this.checkIn,
    required this.checkOut,
    required this.totalPrice,
    required this.status,
  });
}
