import 'package:book_in/wallet/model/wallet_model.dart';
import 'package:hive/hive.dart';

class WalletServices {
  final Box walletBox;
  final Box<TransactionModel> transactionBox;

  WalletServices({required this.walletBox, required this.transactionBox});

  /// initialize wallet
  void initialWallet() {
    if (!walletBox.containsKey('balance')) {
      walletBox.put('balance', 100.0);
      transactionBox.add(
        TransactionModel(
          type: 'deposit',
          amount: 100.0,
          dateTime: DateTime.now(),
          description: 'Login Bonus',
        ),
      );
    }
  }

  double getCurrentBalance() {
    return walletBox.get('balance', defaultValue: 0.0) as double;
  }

  void addMoney(double amount) {
    final currentBalance = getCurrentBalance();
    walletBox.put('balance', currentBalance + amount);
    transactionBox.add(
      TransactionModel(
        type: 'deposit',
        amount: amount,
        dateTime: DateTime.now(),
      ),
    );
  }

  bool bookiHotel(double bookingAmount) {
    final balance = getCurrentBalance();
    if (balance >= bookingAmount) {
      walletBox.put('balance', balance - bookingAmount);
      transactionBox.add(
        TransactionModel(
          type: 'debit',
          amount: bookingAmount,
          dateTime: DateTime.now(),
        ),
      );
      return true;
    } else {
      return false;
    }
  }

  void refund(double amount) {
    final currentBalance = getCurrentBalance();
    walletBox.put('balance', currentBalance + amount);
    transactionBox.add(
      TransactionModel(
        type: 'Refund',
        amount: amount,
        dateTime: DateTime.now(),
      ),
    );
  }

  /// Clear transactions & return updated list
  List<TransactionModel> clearTrnsaction() {
    transactionBox.clear();
    return getAllTransationModel(); // always returns fresh list
  }

  List<TransactionModel> getAllTransationModel() {
    return transactionBox.values.toList();
  }

  /// Refresh list from Hive
  List<TransactionModel> refreshTransactions() {
    return transactionBox.values.toList();
  }
}
