import 'package:hive/hive.dart';
part 'wallet_model.g.dart';

@HiveType(typeId: 0)
class TransactionModel {
  @HiveField(0)
  final String type;
  @HiveField(1)
  final double amount;
  @HiveField(2)
  final DateTime dateTime;
  @HiveField(3)
    final String? description;



  const TransactionModel({
    required this.type,
    required this.amount,
    required this.dateTime,
    this.description,

  });
}
