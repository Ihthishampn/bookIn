class NameGetModel {
  final String name;
  final String email;

  NameGetModel( {required this.name,required this.email});

  // from json
  factory NameGetModel.fromJson(Map<String, dynamic> json) =>
      NameGetModel(
        email: json['email'],
        name: json['userName']);
}
