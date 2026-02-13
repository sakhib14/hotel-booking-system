import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/guest.dart';
import '../models/room.dart';
import '../models/reservation.dart';
import '../models/payment.dart';

class StorageService {
  static final StorageService instance = StorageService._init();
  late SharedPreferences _prefs;
  bool _initialized = false;

  StorageService._init();

  Future<void> init() async {
    if (!_initialized) {
      _prefs = await SharedPreferences.getInstance();
      _initialized = true;
      await _insertSampleDataIfNeeded();
    }
  }

  // Auto-incrementing ID counters
  int _getNextId(String key) {
    final currentId = _prefs.getInt('${key}_counter') ?? 0;
    final nextId = currentId + 1;
    _prefs.setInt('${key}_counter', nextId);
    return nextId;
  }

  Future<void> _insertSampleDataIfNeeded() async {
    final rooms = await getAllRooms();
    if (rooms.isEmpty) {
      final sampleRooms = [
        Room(
          roomNumber: '101',
          roomType: 'Single',
          price: 50.0,
          status: 'Available',
          description: 'Cozy single room with basic amenities',
        ),
        Room(
          roomNumber: '102',
          roomType: 'Single',
          price: 50.0,
          status: 'Available',
          description: 'Cozy single room with basic amenities',
        ),
        Room(
          roomNumber: '201',
          roomType: 'Double',
          price: 80.0,
          status: 'Available',
          description: 'Spacious double room with city view',
        ),
        Room(
          roomNumber: '202',
          roomType: 'Double',
          price: 80.0,
          status: 'Available',
          description: 'Spacious double room with city view',
        ),
        Room(
          roomNumber: '301',
          roomType: 'Suite',
          price: 150.0,
          status: 'Available',
          description: 'Luxury suite with king bed and balcony',
        ),
        Room(
          roomNumber: '302',
          roomType: 'Suite',
          price: 150.0,
          status: 'Available',
          description: 'Luxury suite with king bed and balcony',
        ),
        Room(
          roomNumber: '401',
          roomType: 'Deluxe',
          price: 200.0,
          status: 'Available',
          description: 'Premium deluxe room with all amenities',
        ),
      ];

      for (var room in sampleRooms) {
        await createRoom(room);
      }
    }
  }

  // Guest CRUD operations
  Future<int> createGuest(Guest guest) async {
    final guests = await getAllGuests();
    final id = _getNextId('guest');
    final newGuest = guest.copyWith(guestId: id);
    guests.add(newGuest);
    await _saveGuests(guests);
    return id;
  }

  Future<List<Guest>> getAllGuests() async {
    final guestsJson = _prefs.getStringList('guests') ?? [];
    return guestsJson
        .map((json) => Guest.fromMap(jsonDecode(json)))
        .toList()
      ..sort((a, b) => b.registrationDate.compareTo(a.registrationDate));
  }

  Future<Guest?> getGuest(int id) async {
    final guests = await getAllGuests();
    try {
      return guests.firstWhere((g) => g.guestId == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateGuest(Guest guest) async {
    final guests = await getAllGuests();
    final index = guests.indexWhere((g) => g.guestId == guest.guestId);
    if (index != -1) {
      guests[index] = guest;
      await _saveGuests(guests);
    }
  }

  Future<void> deleteGuest(int id) async {
    final guests = await getAllGuests();
    guests.removeWhere((g) => g.guestId == id);
    await _saveGuests(guests);
  }

  Future<void> _saveGuests(List<Guest> guests) async {
    final guestsJson =
        guests.map((g) => jsonEncode(g.toMap())).toList();
    await _prefs.setStringList('guests', guestsJson);
  }

  // Room CRUD operations
  Future<void> createRoom(Room room) async {
    final rooms = await getAllRooms();
    rooms.add(room);
    await _saveRooms(rooms);
  }

  Future<List<Room>> getAllRooms() async {
    final roomsJson = _prefs.getStringList('rooms') ?? [];
    return roomsJson
        .map((json) => Room.fromMap(jsonDecode(json)))
        .toList()
      ..sort((a, b) => a.roomNumber.compareTo(b.roomNumber));
  }

  Future<Room?> getRoom(String roomNumber) async {
    final rooms = await getAllRooms();
    try {
      return rooms.firstWhere((r) => r.roomNumber == roomNumber);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateRoom(Room room) async {
    final rooms = await getAllRooms();
    final index = rooms.indexWhere((r) => r.roomNumber == room.roomNumber);
    if (index != -1) {
      rooms[index] = room;
      await _saveRooms(rooms);
    }
  }

  Future<void> deleteRoom(String roomNumber) async {
    final rooms = await getAllRooms();
    rooms.removeWhere((r) => r.roomNumber == roomNumber);
    await _saveRooms(rooms);
  }

  Future<void> _saveRooms(List<Room> rooms) async {
    final roomsJson = rooms.map((r) => jsonEncode(r.toMap())).toList();
    await _prefs.setStringList('rooms', roomsJson);
  }

  // Reservation CRUD operations
  Future<int> createReservation(Reservation reservation) async {
    final reservations = await getAllReservations();
    final id = _getNextId('reservation');
    final newReservation = reservation.copyWith(bookingId: id);
    reservations.add(newReservation);
    await _saveReservations(reservations);
    return id;
  }

  Future<List<Map<String, dynamic>>> getAllReservationsWithGuests() async {
    final reservations = await getAllReservations();
    final guests = await getAllGuests();
    
    return reservations.map((r) {
      final guest = guests.firstWhere(
        (g) => g.guestId == r.guestId,
        orElse: () => Guest(
          name: 'Unknown',
          contact: 'N/A',
          registrationDate: DateTime.now().toIso8601String(),
        ),
      );
      
      return {
        'booking_id': r.bookingId,
        'guest_id': r.guestId,
        'guest_name': guest.name,
        'room_number': r.roomNumber,
        'check_in_date': r.checkInDate,
        'check_out_date': r.checkOutDate,
        'total_amount': r.totalAmount,
        'status': r.status,
        'booking_date': r.bookingDate,
      };
    }).toList()
      ..sort((a, b) => b['booking_date'].toString().compareTo(a['booking_date'].toString()));
  }

  Future<List<Reservation>> getAllReservations() async {
    final reservationsJson = _prefs.getStringList('reservations') ?? [];
    return reservationsJson
        .map((json) => Reservation.fromMap(jsonDecode(json)))
        .toList();
  }

  Future<Reservation?> getReservation(int id) async {
    final reservations = await getAllReservations();
    try {
      return reservations.firstWhere((r) => r.bookingId == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateReservation(Reservation reservation) async {
    final reservations = await getAllReservations();
    final index =
        reservations.indexWhere((r) => r.bookingId == reservation.bookingId);
    if (index != -1) {
      reservations[index] = reservation;
      await _saveReservations(reservations);
    }
  }

  Future<void> deleteReservation(int id) async {
    final reservations = await getAllReservations();
    reservations.removeWhere((r) => r.bookingId == id);
    await _saveReservations(reservations);
  }

  Future<void> _saveReservations(List<Reservation> reservations) async {
    final reservationsJson =
        reservations.map((r) => jsonEncode(r.toMap())).toList();
    await _prefs.setStringList('reservations', reservationsJson);
  }

  // Payment operations
  Future<int> createPayment(Payment payment) async {
    final payments = await getAllPayments();
    final id = _getNextId('payment');
    final newPayment = payment.copyWith(paymentId: id);
    payments.add(newPayment);
    await _savePayments(payments);
    return id;
  }

  Future<List<Payment>> getAllPayments() async {
    final paymentsJson = _prefs.getStringList('payments') ?? [];
    return paymentsJson
        .map((json) => Payment.fromMap(jsonDecode(json)))
        .toList()
      ..sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
  }

  Future<void> _savePayments(List<Payment> payments) async {
    final paymentsJson = payments.map((p) => jsonEncode(p.toMap())).toList();
    await _prefs.setStringList('payments', paymentsJson);
  }

  // Dashboard statistics
  Future<Map<String, dynamic>> getDashboardStats() async {
    final rooms = await getAllRooms();
    final guests = await getAllGuests();
    final reservations = await getAllReservations();
    final reservationsWithGuests = await getAllReservationsWithGuests();

    final totalRooms = rooms.length;
    final occupiedRooms = rooms.where((r) => r.status == 'Occupied').length;
    final totalGuests = guests.length;
    final activeBookings =
        reservations.where((r) => r.status == 'Confirmed').length;

    return {
      'totalRooms': totalRooms,
      'occupiedRooms': occupiedRooms,
      'availableRooms': totalRooms - occupiedRooms,
      'totalGuests': totalGuests,
      'activeBookings': activeBookings,
      'recentBookings': reservationsWithGuests.take(10).toList(),
    };
  }

  // Reports data
  Future<Map<String, dynamic>> getReportsData() async {
    final rooms = await getAllRooms();
    final reservations = await getAllReservations();
    final payments = await getAllPayments();

    final totalRevenue = reservations
        .where((r) => r.status == 'Checked-Out')
        .fold<double>(0, (sum, r) => sum + (r.totalAmount ?? 0));

    final totalPayments =
        payments.fold<double>(0, (sum, p) => sum + p.amount);

    final totalBookings = reservations.length;
    final completedBookings =
        reservations.where((r) => r.status == 'Checked-Out').length;

    // Room type analysis
    final roomTypeMap = <String, Map<String, dynamic>>{};
    for (var room in rooms) {
      if (!roomTypeMap.containsKey(room.roomType)) {
        roomTypeMap[room.roomType] = {
          'room_type': room.roomType,
          'total': 0,
          'occupied': 0,
          'available': 0,
          'revenue': 0.0,
        };
      }
      roomTypeMap[room.roomType]!['total'] =
          (roomTypeMap[room.roomType]!['total'] as int) + 1;
      if (room.status == 'Occupied') {
        roomTypeMap[room.roomType]!['occupied'] =
            (roomTypeMap[room.roomType]!['occupied'] as int) + 1;
      } else if (room.status == 'Available') {
        roomTypeMap[room.roomType]!['available'] =
            (roomTypeMap[room.roomType]!['available'] as int) + 1;
      }
    }

    // Calculate revenue per room type
    for (var reservation in reservations) {
      if (reservation.status == 'Checked-Out' ||
          reservation.status == 'Checked-In') {
        final room = await getRoom(reservation.roomNumber);
        if (room != null && roomTypeMap.containsKey(room.roomType)) {
          roomTypeMap[room.roomType]!['revenue'] =
              (roomTypeMap[room.roomType]!['revenue'] as double) +
                  (reservation.totalAmount ?? 0);
        }
      }
    }

    return {
      'totalRevenue': totalRevenue,
      'totalPayments': totalPayments,
      'totalBookings': totalBookings,
      'completedBookings': completedBookings,
      'roomTypeAnalysis': roomTypeMap.values.toList(),
    };
  }

  // Update reservation status (for check-in/check-out)
  Future<void> updateReservationStatus(int bookingId, String status) async {
    final reservation = await getReservation(bookingId);
    if (reservation != null) {
      await updateReservation(reservation.copyWith(status: status));
    }
  }

  // Update room status
  Future<void> updateRoomStatus(String roomNumber, String status) async {
    final room = await getRoom(roomNumber);
    if (room != null) {
      await updateRoom(room.copyWith(status: status));
    }
  }
}
