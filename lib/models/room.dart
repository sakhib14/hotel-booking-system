class Room {
  final String roomNumber;
  final String roomType;
  final double price;
  final String status;
  final String? description;

  Room({
    required this.roomNumber,
    required this.roomType,
    required this.price,
    this.status = 'Available',
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'room_number': roomNumber,
      'room_type': roomType,
      'price': price,
      'status': status,
      'description': description,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      roomNumber: map['room_number'] as String,
      roomType: map['room_type'] as String,
      price: (map['price'] as num).toDouble(),
      status: map['status'] as String? ?? 'Available',
      description: map['description'] as String?,
    );
  }

  Room copyWith({
    String? roomNumber,
    String? roomType,
    double? price,
    String? status,
    String? description,
  }) {
    return Room(
      roomNumber: roomNumber ?? this.roomNumber,
      roomType: roomType ?? this.roomType,
      price: price ?? this.price,
      status: status ?? this.status,
      description: description ?? this.description,
    );
  }
}
