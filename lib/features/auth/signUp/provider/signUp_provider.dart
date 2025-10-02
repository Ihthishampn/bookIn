import 'package:book_in/features/auth/signUp/services/signUpServices.dart';
import 'package:book_in/features/entry/ENTRY_bottom_navigationbar/bottom_nav_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupProvider with ChangeNotifier {
  final Signupservices _signupservices = Signupservices();

  bool isLoading = false;
  String? error;
  bool logined = false;

  Future<void> handleSignUp({
    required String userName,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    if (isLoading) return;
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      await _signupservices.signUp(
        userName: userName,
        email: email,
        password: password,
      );
      logined = true;
      Navigator.of(context).pushAndRemoveUntil(
        PageRouteBuilder(
          reverseTransitionDuration: Duration.zero,
          transitionDuration: Duration.zero,
          pageBuilder: (context, animation, secondaryAnimation) =>
              EntryScreen(),
        ),
        (route) => false,
      );
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            'Sign Up complete',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case "email-already-in-use":
          message = "This email is already in use. Try with another email or login";
          break;
        case "invalid-email":
          message = "Please enter a valid email address.";
          break;
        case "weak-password":
          message = "Password should be at least 6 characters.";
          break;
        case "operation-not-allowed":
          message = "Email/password accounts are not enabled.";
          break;
        case "user-disabled":
          message = "This user account has been disabled.";
          break;
        default:
          message = "Something went wrong. Please try again.";
      }
            ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(
            message,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      );
    } catch (e) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(
            "some error occured, try again",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
