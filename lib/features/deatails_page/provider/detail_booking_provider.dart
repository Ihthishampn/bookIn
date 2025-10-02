import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class BookingProvidercus extends ChangeNotifier {
  bool isLoading = false;

  Future<bool> bookHotel({
    required dynamic wallet, // your wallet service
    required double amount,
    required String hotelName,
    required int persons,
    required DateTime checkIn,
    required DateTime checkOut,
    required int days,
  }) async {
    isLoading = true;
    notifyListeners();

    bool result = false;

    try {
      // Deduct amount from wallet
      bool success = await wallet.bookiHotel(amount);
      if (!success) {
        result = false;
        return result;
      }

      // Prepare booking data
      final userId = FirebaseAuth.instance.currentUser!.uid;
      final bookingId = 'hotel_${DateTime.now().millisecondsSinceEpoch}';
      final createdAt = DateTime.now();

      final bookingData = {
        'amount': amount.toString(),
        'bookingId': bookingId,
        'checkIn': checkIn.toIso8601String(),
        'checkOut': checkOut.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
        'days': days,
        'hotelName': hotelName,
        'persons': persons,
        'userId': userId,
      };

      // Save to Firestore
      await FirebaseFirestore.instance
          .collection('bookings')
          .doc(bookingId)
          .set(bookingData);

      result = true;
      return result;
    } catch (e) { 
      print(e);
      result = false;
      return result;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
