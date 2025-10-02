import 'package:book_in/features/auth/foreget_password/services/forget_pass_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PasswordProvider with ChangeNotifier {
  final ForgetPassServices _forgetPassServices = ForgetPassServices();
  bool isLoading = false;
  String? message;

  Future<void> handlePass(String email, BuildContext context) async {
    if (isLoading) return;
    isLoading = true;
    message = null;
    notifyListeners();

    try {
      await _forgetPassServices.forgetPass(email);
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      message = "Password reset link sent if the email is registered. Check your inbox & spam."
;

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.black, content: Text(message!)),
      );
    } on FirebaseAuthException catch (e) {
     switch (e.code) {
  case "invalid-email":
    message = "The email address is not valid.";
    break;
  case "user-disabled":
    message = "This user has been disabled.";
    break;
  case "user-not-found":
    message = "No user found for that email.";
    break;
  case "wrong-password":
    message = "Incorrect password."; // usually not needed in forgot password
    break;
  case "email-already-in-use":
    message = "This email is already registered.";
    break;
  case "operation-not-allowed":
    message = "This operation is not allowed. Contact support.";
    break;
  case "weak-password":
    message = "The password is too weak.";
    break;
  case "too-many-requests":
    message = "Too many requests. Try again later.";
    break;
  case "network-request-failed":
    message = "Network error. Check your internet connection.";
    break;
  case "requires-recent-login":
    message = "Please login again to perform this action.";
    break;
  default:
    message = e.message ?? "Something went wrong. Please try again.";
}

      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(message!)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "some error occured, try again with a valid/registered email",
          ),
        ),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
