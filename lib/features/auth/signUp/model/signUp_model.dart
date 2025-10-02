class SignupModel {
  final String uid;
  final String userName;
  final String email;

  SignupModel({required this.email, required this.uid, required this.userName});

  // to json

  Map<String, dynamic> toJson() {
    return {"uid": uid, "userName": userName, "email": email};
  }
}
