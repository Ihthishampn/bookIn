import 'package:book_in/features/booking/model/booking_get_model.dart';
import 'package:book_in/features/booking/provider/firebase_boooking_provider.dart';
import 'package:book_in/features/booking/services/firebase_booking_get.dart';
import 'package:book_in/features/booking/widgets/appbarTitle.dart';
import 'package:book_in/features/booking/widgets/buildError.dart';
import 'package:book_in/features/booking/widgets/buildLoading.dart';
import 'package:book_in/features/booking/widgets/canclebooking.dart';
import 'package:book_in/wallet/model/wallet_model.dart';
import 'package:book_in/wallet/services/wallet_hive_services.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import '../widgets/booking_Customs_Widgest.dart';
import '../provider/booking_provider.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerbooking = Provider.of<FirebaseBoookingProvider>(
      context,
      listen: false,
    );
    final bookingProIndex = Provider.of<BookingProvider>(context).selectIndex;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title:Appbartitle()
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),
            
            // Enhanced Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    spreadRadius: 0,
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Consumer<BookingProvider>(
                builder: (context, provider, _) {
                  return Row(
                    children: [
                      Expanded(
                        child: BookingCustomsWidgest(
                          title: "Incoming\nBooking",
                          icon: Icons.calendar_today,
                          index: 0,
                          provider: provider,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: BookingCustomsWidgest(
                          title: "Past\nBooking",
                          icon: Icons.history,
                          index: 1,
                          provider: provider,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Booking Content
            bookingProIndex == -1
                ? const SizedBox.shrink()
                : StreamBuilder<List<Hotel>>(
                    stream: providerbooking.handleHotelsFetch(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Buildloading();
                      }

                      if (snapshot.hasError) {
                        return Builderror();
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return _buildEmpty(
                          bookingProIndex == 0
                              ? "No upcoming bookings"
                              : "No past bookings yet",
                        );
                      }

                      final now = DateTime.now();
                      final today = DateTime(now.year, now.month, now.day);

                      final incoming = snapshot.data!.where((hotel) {
                        final checkOutDate = DateTime(
                          hotel.checkOut.year,
                          hotel.checkOut.month,
                          hotel.checkOut.day,
                        );
                        return checkOutDate.isAtSameMomentAs(today) ||
                            checkOutDate.isAfter(today);
                      }).toList();

                      final past = snapshot.data!.where((hotel) {
                        final checkOutDate = DateTime(
                          hotel.checkOut.year,
                          hotel.checkOut.month,
                          hotel.checkOut.day,
                        );
                        return checkOutDate.isBefore(today);
                      }).toList();

                      final bookingsToShow = bookingProIndex == 0
                          ? incoming
                          : past;

                      if (bookingsToShow.isEmpty) {
                        return _buildEmpty(
                          bookingProIndex == 0
                              ? "No upcoming bookings"
                              : "No past bookings yet",
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 24),
                        itemCount: bookingsToShow.length,
                        itemBuilder: (context, index) {
                          final hotel = bookingsToShow[index];
                          final checkOutDate = DateTime(
                            hotel.checkOut.year,
                            hotel.checkOut.month,
                            hotel.checkOut.day,
                          );

                          return _buildBookingCard(
                            context,
                            hotel,
                            showCancel:
                                checkOutDate.isAtSameMomentAs(today) ||
                                checkOutDate.isAfter(today),
                          );
                        },
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  // --- Enhanced UI Helpers ---

  

  

  Widget _buildEmpty(String message) {
    return Container(
      height: 400,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF667EEA).withOpacity(0.1),
                    const Color(0xFF764BA2).withOpacity(0.1),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF667EEA).withOpacity(0.2),
                      const Color(0xFF764BA2).withOpacity(0.2),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calendar_today_outlined,
                  size: 64,
                  color: Color(0xFF667EEA),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF1A202C),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Your bookings will appear here',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(
    BuildContext context,
    Hotel hotel, {
    required bool showCancel,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with gradient
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.hotel,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hotel.hotelName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            showCancel ? 'ACTIVE' : 'COMPLETED',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Details Section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Date Information
                  Row(
                    children: [
                      Expanded(
                        child: _buildDateCard(
                          icon: Icons.login_rounded,
                          label: 'Check-in',
                          date: hotel.checkIn,
                          color: const Color(0xFF10B981),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDateCard(
                          icon: Icons.logout_rounded,
                          label: 'Check-out',
                          date: hotel.checkOut,
                          color: const Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Info Grid
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildInfoItem(
                                Icons.today_rounded,
                                'Days',
                                '${hotel.days}',
                                const Color(0xFF667EEA),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: const Color(0xFFE2E8F0),
                            ),
                            Expanded(
                              child: _buildInfoItem(
                                Icons.people_rounded,
                                'Persons',
                                '${hotel.persons}',
                                const Color(0xFF8B5CF6),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24, color: Color(0xFFE2E8F0)),
                        _buildInfoRow(
                          Icons.schedule_rounded,
                          'Booked on',
                          '${hotel.createdAt.day}/${hotel.createdAt.month}/${hotel.createdAt.year}',
                          const Color(0xFF64748B),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF10B981).withOpacity(0.1),
                                const Color(0xFF059669).withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.payments_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Total Amount',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF064E3B),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '\$${hotel.amount}',
                                style: const TextStyle(
                                  fontSize: 22,
                                  color: Color(0xFF10B981),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Cancel Button
                  if (showCancel) ...[
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      height: 54,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFEF4444).withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () async {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              title: const Text(
                                'Cancel Booking?',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              content: const Text(
                                'Are you sure you want to cancel this booking? The amount will be refunded to your wallet.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('No, Keep it'),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFEF4444),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () async {
                                    FirebaseHotelGetServices().deleteBooking(
                                      hotel.id,
                                    );
                                    final walletBox = await Hive.openBox('walletBox');
                                    final transactionBox =
                                        await Hive.openBox<TransactionModel>(
                                          'transactionBox',
                                        );
                                    WalletServices(
                                      walletBox: walletBox,
                                      transactionBox: transactionBox,
                                    ).refund(double.parse(hotel.amount));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Booking canceled! Refund will be added shortly.',
                                        ),
                                        backgroundColor: Color(0xFF10B981),
                                      ),
                                    );
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Yes, Cancel'),
                                ),
                              ],
                            ),
                          );
                        },
                        child:   Canclebooking(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateCard({
    required IconData icon,
    required String label,
    required DateTime date,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${date.day}/${date.month}/${date.year}',
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: 24, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}