class Hotel {
  final String id;
  final String amount;
  final DateTime checkIn;
  final DateTime checkOut;
  final DateTime createdAt;
  final int days;
  final String hotelName;
  final int persons;

  Hotel({
    required this.id,
    required this.amount,
    required this.checkIn,
    required this.checkOut,
    required this.createdAt,
    required this.days,
    required this.hotelName,
    required this.persons,
  });

  // from json

  factory Hotel.fromJson(Map<String, dynamic> data,String id) {
    return Hotel(
      id: id,
      amount: data['amount'],
      checkIn: DateTime.parse(data['checkIn']),
      checkOut: DateTime.parse(data['checkOut']),
      createdAt: DateTime.parse(data['createdAt']),
      days: data['days'],
      hotelName: data['hotelName'],
      persons: data['persons'],
    );
  }
}
