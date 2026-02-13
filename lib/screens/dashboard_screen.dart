import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../widgets/stat_card.dart';
import '../widgets/reservation_dialog.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic>? _stats;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() => _isLoading = true);
    final stats = await StorageService.instance.getDashboardStats();
    setState(() {
      _stats = stats;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDashboardData,
            tooltip: 'Refresh',
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await showDialog(
            context: context,
            builder: (context) => const ReservationDialog(),
          );
          if (result == true) {
            _loadDashboardData();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('New Reservation'),
        backgroundColor: const Color(0xFF3498DB),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadDashboardData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats Grid
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 1.5,
                      children: [
                        StatCard(
                          title: 'Total Rooms',
                          value: _stats!['totalRooms'].toString(),
                          icon: Icons.hotel_rounded,
                          color: const Color(0xFF3498DB),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3498DB), Color(0xFF2980B9)],
                          ),
                        ),
                        StatCard(
                          title: 'Occupied',
                          value: _stats!['occupiedRooms'].toString(),
                          icon: Icons.meeting_room_rounded,
                          color: const Color(0xFFE74C3C),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE74C3C), Color(0xFFC0392B)],
                          ),
                        ),
                        StatCard(
                          title: 'Available',
                          value: _stats!['availableRooms'].toString(),
                          icon: Icons.check_circle_rounded,
                          color: const Color(0xFF2ECC71),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF2ECC71), Color(0xFF27AE60)],
                          ),
                        ),
                        StatCard(
                          title: 'Total Guests',
                          value: _stats!['totalGuests'].toString(),
                          icon: Icons.people_rounded,
                          color: const Color(0xFF9B59B6),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF9B59B6), Color(0xFF8E44AD)],
                          ),
                        ),
                        StatCard(
                          title: 'Active Bookings',
                          value: _stats!['activeBookings'].toString(),
                          icon: Icons.book_online_rounded,
                          color: const Color(0xFFF39C12),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF39C12), Color(0xFFE67E22)],
                          ),
                        ),
                        StatCard(
                          title: 'Occupancy Rate',
                          value: _stats!['totalRooms'] > 0
                              ? '${((_stats!['occupiedRooms'] / _stats!['totalRooms']) * 100).toStringAsFixed(1)}%'
                              : '0%',
                          icon: Icons.analytics_rounded,
                          color: const Color(0xFF1ABC9C),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1ABC9C), Color(0xFF16A085)],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Recent Bookings Section
                    Text(
                      'Recent Bookings',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2C3E50),
                          ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: Colors.grey.shade200,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildTableHeader('Booking ID', flex: 1),
                                _buildTableHeader('Guest Name', flex: 2),
                                _buildTableHeader('Room', flex: 1),
                                _buildTableHeader('Check In', flex: 2),
                                _buildTableHeader('Check Out', flex: 2),
                                _buildTableHeader('Status', flex: 1),
                              ],
                            ),
                          ),
                          const Divider(height: 1),
                          if (_stats!['recentBookings'].isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(48),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.inbox_rounded,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(height: 16),
                                  Text(
                                    'No recent bookings',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _stats!['recentBookings'].length,
                              separatorBuilder: (context, index) =>
                                  const Divider(height: 1),
                              itemBuilder: (context, index) {
                                final booking = _stats!['recentBookings'][index];
                                return _buildBookingRow(booking);
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildTableHeader(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Color(0xFF2C3E50),
        ),
      ),
    );
  }

  Widget _buildBookingRow(Map<String, dynamic> booking) {
    final status = booking['status'] as String;
    Color statusColor;
    switch (status) {
      case 'Confirmed':
        statusColor = const Color(0xFF3498DB);
        break;
      case 'Checked-In':
        statusColor = const Color(0xFF2ECC71);
        break;
      case 'Checked-Out':
        statusColor = const Color(0xFF95A5A6);
        break;
      case 'Cancelled':
        statusColor = const Color(0xFFE74C3C);
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '#${booking['booking_id']}',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF2C3E50),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              booking['name'] ?? 'N/A',
              style: const TextStyle(color: Color(0xFF2C3E50)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF3498DB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                booking['room_number'] ?? 'N/A',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3498DB),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _formatDate(booking['check_in_date']),
              style: const TextStyle(color: Color(0xFF2C3E50)),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _formatDate(booking['check_out_date']),
              style: const TextStyle(color: Color(0xFF2C3E50)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Text(
                status,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: statusColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic date) {
    if (date == null) return 'N/A';
    try {
      final parsedDate = DateTime.parse(date.toString());
      return DateFormat('MMM dd, yyyy').format(parsedDate);
    } catch (e) {
      return date.toString();
    }
  }
}
