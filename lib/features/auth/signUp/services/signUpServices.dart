import 'package:book_in/features/auth/signUp/model/signUp_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signupservices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<SignupModel> signUp({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      if (user != null) {
        SignupModel mod = SignupModel(
          email: email,
          uid: user.uid,
          userName: userName,
        );
        await _firebaseFirestore
            .collection("users")
            .doc(user.uid)
            .set(mod.toJson());
        return mod;
      } else {
        throw Exception('sign up failed');
      }
    } on FirebaseAuthException {
      rethrow;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
