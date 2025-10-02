import 'package:book_in/services/firebase_user_service.dart';
import 'package:flutter/material.dart';

class Namegetprovider with ChangeNotifier {
  bool IsLoading = false;

  String? username;
  String? email;

  final FirebaseUserService _firebaseUserService = FirebaseUserService();
  Namegetprovider() {
    handleName();
  }
  Future<void> handleName() async {
    IsLoading = true;
    notifyListeners();

    try {
      final name = await _firebaseUserService.nameGet();
      if (name != null) {
        username = name.name;
        email = name.email;
      } else {
        username = 'User';
        email = 'no email';
      }
    } catch (e) {
      print('$e');
    } finally {
      IsLoading = false;
      notifyListeners();
    }
  }
}
