class Guest {
  final int? guestId;
  final String name;
  final String contact;
  final String? email;
  final String? idProof;
  final String? address;
  final String registrationDate;

  Guest({
    this.guestId,
    required this.name,
    required this.contact,
    this.email,
    this.idProof,
    this.address,
    required this.registrationDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'guest_id': guestId,
      'name': name,
      'contact': contact,
      'email': email,
      'id_proof': idProof,
      'address': address,
      'registration_date': registrationDate,
    };
  }

  factory Guest.fromMap(Map<String, dynamic> map) {
    return Guest(
      guestId: map['guest_id'] as int?,
      name: map['name'] as String,
      contact: map['contact'] as String,
      email: map['email'] as String?,
      idProof: map['id_proof'] as String?,
      address: map['address'] as String?,
      registrationDate: map['registration_date'] as String,
    );
  }

  Guest copyWith({
    int? guestId,
    String? name,
    String? contact,
    String? email,
    String? idProof,
    String? address,
    String? registrationDate,
  }) {
    return Guest(
      guestId: guestId ?? this.guestId,
      name: name ?? this.name,
      contact: contact ?? this.contact,
      email: email ?? this.email,
      idProof: idProof ?? this.idProof,
      address: address ?? this.address,
      registrationDate: registrationDate ?? this.registrationDate,
    );
  }
}
