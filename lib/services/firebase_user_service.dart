import 'package:book_in/features/home/model/name_get_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseUserService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<NameGetModel?> nameGet() async {
    try {
      final data = await _firebaseFirestore
          .collection('users')
          .doc(_auth.currentUser!.uid)
          .get();

      if (data.exists) {
        final res = data.data() as Map<String, dynamic>;
        return NameGetModel.fromJson(res);
      } else {
        return null;
      }
    } catch (e) {
      print('name getting error $e');
      return null;
    }
  }
}
