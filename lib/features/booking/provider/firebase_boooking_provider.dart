import 'package:book_in/features/booking/model/booking_get_model.dart';
import 'package:book_in/features/booking/services/firebase_booking_get.dart';
import 'package:flutter/widgets.dart';

class FirebaseBoookingProvider with ChangeNotifier {
  final FirebaseHotelGetServices _firebaseHotelGetServices =
      FirebaseHotelGetServices();

  Stream<List<Hotel>> handleHotelsFetch() {
    return _firebaseHotelGetServices.streamHotels();
  }
}
