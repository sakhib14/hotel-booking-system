class Payment {
  final int? paymentId;
  final int bookingId;
  final double amount;
  final String paymentMethod;
  final String paymentDate;

  Payment({
    this.paymentId,
    required this.bookingId,
    required this.amount,
    required this.paymentMethod,
    required this.paymentDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'payment_id': paymentId,
      'booking_id': bookingId,
      'amount': amount,
      'payment_method': paymentMethod,
      'payment_date': paymentDate,
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      paymentId: map['payment_id'] as int?,
      bookingId: map['booking_id'] as int,
      amount: (map['amount'] as num).toDouble(),
      paymentMethod: map['payment_method'] as String,
      paymentDate: map['payment_date'] as String,
    );
  }

  Payment copyWith({
    int? paymentId,
    int? bookingId,
    double? amount,
    String? paymentMethod,
    String? paymentDate,
  }) {
    return Payment(
      paymentId: paymentId ?? this.paymentId,
      bookingId: bookingId ?? this.bookingId,
      amount: amount ?? this.amount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentDate: paymentDate ?? this.paymentDate,
    );
  }
}
