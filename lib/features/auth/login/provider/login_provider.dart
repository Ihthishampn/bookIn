import 'package:book_in/features/auth/login/services/login_services.dart';
import 'package:book_in/features/entry/ENTRY_bottom_navigationbar/bottom_nav_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginProvider with ChangeNotifier {
  final LoginServices _loginServices = LoginServices();
  bool isLoading = false;
  String? message;

  Future<void> handleLogin({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    if (isLoading) return;
    isLoading = true;
    message = null;
    notifyListeners();

    try {
      await _loginServices.login(email: email, password: password);

      message = "Login Successful";
       Navigator.of(context).pushAndRemoveUntil(
        PageRouteBuilder(
          reverseTransitionDuration: Duration.zero,
          transitionDuration: Duration.zero,
          pageBuilder: (context, animation, secondaryAnimation) =>
              EntryScreen(),
        ),
        (route) => false,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            message!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
   } on FirebaseAuthException catch (e) {
  switch (e.code) {
    case 'user-not-found':
      message = "No user found with this email";
      break;
    case 'wrong-password':
      message = "Incorrect password";
      break;
    case 'user-disabled':
      message = "This user has been disabled";
      break;
    case 'invalid-email':
      message = "The email address is invalid";
      break;
    default:
      // Only show generic auth message for unexpected errors
      message = "Authentication failed. Please check your credentials or try again.";
      break;
  }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            message!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } catch (e) {
      // Catch all other errors
      message = "Something went wrong. Please try again.";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            message!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
