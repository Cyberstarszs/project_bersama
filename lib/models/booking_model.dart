class BookingModel {
  final String id;
  final DateTime dateTime;
  final int tableNumber;
  final int guestCount;
  final double totalPrice;
  final String paymentMethod;
  final String status; // contoh: "Berhasil", "Menunggu", dll

  BookingModel({
    required this.id,
    required this.dateTime,
    required this.tableNumber,
    required this.guestCount,
    required this.totalPrice,
    required this.paymentMethod,
    required this.status,
  });
}
