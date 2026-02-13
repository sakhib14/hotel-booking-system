class Reservation {
  final int? bookingId;
  final int guestId;
  final String roomNumber;
  final String checkInDate;
  final String checkOutDate;
  final double? totalAmount;
  final String status;
  final String bookingDate;

  Reservation({
    this.bookingId,
    required this.guestId,
    required this.roomNumber,
    required this.checkInDate,
    required this.checkOutDate,
    this.totalAmount,
    this.status = 'Confirmed',
    required this.bookingDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'booking_id': bookingId,
      'guest_id': guestId,
      'room_number': roomNumber,
      'check_in_date': checkInDate,
      'check_out_date': checkOutDate,
      'total_amount': totalAmount,
      'status': status,
      'booking_date': bookingDate,
    };
  }

  factory Reservation.fromMap(Map<String, dynamic> map) {
    return Reservation(
      bookingId: map['booking_id'] as int?,
      guestId: map['guest_id'] as int,
      roomNumber: map['room_number'] as String,
      checkInDate: map['check_in_date'] as String,
      checkOutDate: map['check_out_date'] as String,
      totalAmount: map['total_amount'] != null 
          ? (map['total_amount'] as num).toDouble() 
          : null,
      status: map['status'] as String? ?? 'Confirmed',
      bookingDate: map['booking_date'] as String,
    );
  }

  Reservation copyWith({
    int? bookingId,
    int? guestId,
    String? roomNumber,
    String? checkInDate,
    String? checkOutDate,
    double? totalAmount,
    String? status,
    String? bookingDate,
  }) {
    return Reservation(
      bookingId: bookingId ?? this.bookingId,
      guestId: guestId ?? this.guestId,
      roomNumber: roomNumber ?? this.roomNumber,
      checkInDate: checkInDate ?? this.checkInDate,
      checkOutDate: checkOutDate ?? this.checkOutDate,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
    );
  }
}
