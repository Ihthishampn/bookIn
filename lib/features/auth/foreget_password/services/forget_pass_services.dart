import 'package:firebase_auth/firebase_auth.dart';

class ForgetPassServices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<void> forgetPass(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException {
      rethrow;
    } catch (e) {
  throw Exception(e.toString());

    }
  }
}

