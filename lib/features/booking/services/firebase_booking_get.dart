import 'package:book_in/features/booking/model/booking_get_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirebaseHotelGetServices {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<List<Hotel>> streamHotels() {
    return _firebaseFirestore
        .collection('bookings')
        .where('userId', isEqualTo: _auth.currentUser!.uid)
        .snapshots()
        .map(
          (snap) => snap.docs.map((doc) => Hotel.fromJson(doc.data(),doc.id)).toList(),
        );
  }

  Future<void> deleteBooking(String docId) async {
    await _firebaseFirestore.collection('bookings').doc(docId).delete();
  }
}
