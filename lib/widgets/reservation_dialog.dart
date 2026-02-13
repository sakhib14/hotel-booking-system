import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/guest.dart';
import '../models/room.dart';
import '../models/reservation.dart';
import '../services/storage_service.dart';

class ReservationDialog extends StatefulWidget {
  final Guest? preselectedGuest;
  final Room? preselectedRoom;

  const ReservationDialog({
    super.key,
    this.preselectedGuest,
    this.preselectedRoom,
  });

  @override
  State<ReservationDialog> createState() => _ReservationDialogState();
}

class _ReservationDialogState extends State<ReservationDialog> {
  Guest? _selectedGuest;
  Room? _selectedRoom;
  DateTime _checkInDate = DateTime.now();
  DateTime _checkOutDate = DateTime.now().add(const Duration(days: 1));
  
  List<Guest> _guests = [];
  List<Room> _availableRooms = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _selectedGuest = widget.preselectedGuest;
    _selectedRoom = widget.preselectedRoom;
    _loadData();
  }

  Future<void> _loadData() async {
    final guests = await StorageService.instance.getAllGuests();
    final rooms = await StorageService.instance.getAllRooms();
    final availableRooms = rooms.where((r) => r.status == 'Available').toList();
    
    setState(() {
      _guests = guests;
      _availableRooms = availableRooms;
      _isLoading = false;
    });
  }

  double _calculateTotal() {
    if (_selectedRoom == null) return 0;
    final days = _checkOutDate.difference(_checkInDate).inDays;
    return _selectedRoom!.price * days;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 600,
        constraints: const BoxConstraints(maxHeight: 700),
        padding: const EdgeInsets.all(32),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3498DB), Color(0xFF2980B9)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.book_online,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        'New Reservation',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Guest Selection
                          const Text(
                            'Select Guest',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: DropdownButtonFormField<Guest>(
                              value: _selectedGuest,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.person),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                              hint: const Text('Choose a guest'),
                              items: _guests.map((guest) {
                                return DropdownMenuItem(
                                  value: guest,
                                  child: Text(
                                    '${guest.name} - ${guest.contact}',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }).toList(),
                              onChanged: (guest) {
                                setState(() => _selectedGuest = guest);
                              },
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Room Selection
                          const Text(
                            'Select Room',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: DropdownButtonFormField<Room>(
                              value: _selectedRoom,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.hotel),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                              hint: const Text('Choose a room'),
                              items: _availableRooms.map((room) {
                                return DropdownMenuItem(
                                  value: room,
                                  child: Text(
                                    'Room ${room.roomNumber} - ${room.roomType} (\$${room.price}/night)',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }).toList(),
                              onChanged: (room) {
                                setState(() => _selectedRoom = room);
                              },
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Check-in Date
                          const Text(
                            'Check-In Date',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: _checkInDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(const Duration(days: 365)),
                              );
                              if (date != null) {
                                setState(() {
                                  _checkInDate = date;
                                  if (_checkOutDate.isBefore(_checkInDate.add(const Duration(days: 1)))) {
                                    _checkOutDate = _checkInDate.add(const Duration(days: 1));
                                  }
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.calendar_today, color: Color(0xFF3498DB)),
                                  const SizedBox(width: 16),
                                  Text(
                                    DateFormat('EEEE, MMMM d, yyyy').format(_checkInDate),
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Check-out Date
                          const Text(
                            'Check-Out Date',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: _checkOutDate,
                                firstDate: _checkInDate.add(const Duration(days: 1)),
                                lastDate: DateTime.now().add(const Duration(days: 365)),
                              );
                              if (date != null) {
                                setState(() => _checkOutDate = date);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.calendar_today, color: Color(0xFFE74C3C)),
                                  const SizedBox(width: 16),
                                  Text(
                                    DateFormat('EEEE, MMMM d, yyyy').format(_checkOutDate),
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Summary
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2ECC71).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF2ECC71).withOpacity(0.3)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Reservation Summary',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C3E50),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _buildSummaryRow('Duration', '${_checkOutDate.difference(_checkInDate).inDays} night(s)'),
                                if (_selectedRoom != null)
                                  _buildSummaryRow('Price per night', '\$${_selectedRoom!.price.toStringAsFixed(2)}'),
                                const Divider(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Total Amount',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2C3E50),
                                      ),
                                    ),
                                    Text(
                                      '\$${_calculateTotal().toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2ECC71),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: _canCreateReservation() ? _createReservation : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3498DB),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Create Reservation'),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    );
  }

  bool _canCreateReservation() {
    return _selectedGuest != null && _selectedRoom != null;
  }

  Future<void> _createReservation() async {
    if (!_canCreateReservation()) return;

    final reservation = Reservation(
      guestId: _selectedGuest!.guestId!,
      roomNumber: _selectedRoom!.roomNumber,
      checkInDate: _checkInDate.toIso8601String().split('T')[0],
      checkOutDate: _checkOutDate.toIso8601String().split('T')[0],
      totalAmount: _calculateTotal(),
      status: 'Confirmed',
      bookingDate: DateTime.now().toIso8601String(),
    );

    await StorageService.instance.createReservation(reservation);

    if (mounted) {
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reservation created for ${_selectedGuest!.name}'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }
}
