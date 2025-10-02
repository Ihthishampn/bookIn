
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_in/features/deatails_page/provider/datePickerProvider.dart';
import 'package:book_in/features/deatails_page/provider/detail_booking_provider.dart';
import 'package:book_in/features/deatails_page/widgets/bookYourStayHeadinfText.dart';
import 'package:book_in/features/deatails_page/widgets/total_price_card.dart';
import 'package:book_in/features/deatails_page/widgets/date_selector.dart';
import 'package:book_in/features/deatails_page/widgets/guest_selector.dart';
import 'package:book_in/features/deatails_page/widgets/booking_dialog.dart';
import 'package:book_in/wallet/provider/wallet_stripe_provider.dart';

class BookingContainer extends StatelessWidget {
  final String price;
  final String hotelName;

  const BookingContainer({
    super.key,
    required this.price,
    required this.hotelName,
  });

  Future<void> _selectStartDate(BuildContext context) async {
    final provider = context.read<Datepickerprovider>();
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF667EEA),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1A1A1A),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) provider.setStartDate(picked);
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final provider = context.read<Datepickerprovider>();
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.endDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF667EEA),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1A1A1A),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) provider.setEndDate(picked, context);
  }

  Future<void> _handleBooking(BuildContext context) async {
    final dateProvider = context.read<Datepickerprovider>();
    final bookingPro = context.read<BookingProvidercus>();
    final wallet = context.read<WalletStripeProvider>().walletServices;

    if (dateProvider.startDate == null || dateProvider.endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select check-in and check-out dates'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    int guests = dateProvider.guest;
    if (guests < 1) guests = 1;
    if (guests > 6) guests = 6;

    int pricePerNight = int.tryParse(price) ?? 0;
    int totalPrice = pricePerNight * dateProvider.diffOfDays * guests;

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Confirm Booking',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Do you want to book this hotel for \$$totalPrice?',
          style: TextStyle(color: Colors.grey[700]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF667EEA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Confirm',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    bool success = await bookingPro.bookHotel(
      wallet: wallet,
      amount: totalPrice.toDouble(),
      hotelName: hotelName,
      persons: guests,
      checkIn: dateProvider.startDate!,
      checkOut: dateProvider.endDate!,
      days: dateProvider.diffOfDays,
    );

    await BookingDialog.show(context, success);
  }

  @override
  Widget build(BuildContext context) {
    final bookingPro = context.watch<BookingProvidercus>();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF667EEA).withOpacity(0.05),
            const Color(0xFF764BA2).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF667EEA).withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Bookyourstayheadinftext(),
            const SizedBox(height: 20),
            TotalPriceCard(price: price),
            const SizedBox(height: 24),
            DateSelector(
              label: "Check-in Date",
              onTap: () => _selectStartDate(context),
              isCheckIn: true,
            ),
            const SizedBox(height: 16),
            DateSelector(
              label: "Check-out Date",
              onTap: () => _selectEndDate(context),
              isCheckIn: false,
            ),
            const SizedBox(height: 24),
            const Text(
              "Number of guests",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 12),
            const GuestSelector(),
            const SizedBox(height: 24),
            SizedBox(
              height: 56,
              width: double.infinity,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    bookingPro.isLoading ? Colors.grey : const Color(0xFF667EEA),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  elevation: MaterialStateProperty.all(8),
                  shadowColor: MaterialStateProperty.all(
                    const Color(0xFF667EEA).withOpacity(0.4),
                  ),
                ),
                onPressed: bookingPro.isLoading ? null : () => _handleBooking(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (bookingPro.isLoading)
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    if (bookingPro.isLoading) const SizedBox(width: 12),
                    Text(
                      bookingPro.isLoading ? 'Processing...' : 'Confirm Booking',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}