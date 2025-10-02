import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../services/stripe_services.dart';
import '../services/wallet_hive_services.dart';

class WalletStripeProvider with ChangeNotifier {
  bool isLoading = false;
  String currentSelection = '';
  final WalletServices walletServices;

  WalletStripeProvider({required this.walletServices}) {
    walletServices.initialWallet();
  }

  // Select amount for payment
  void selectAmount(String val) {
    currentSelection = val;
    notifyListeners();
  }

  // Pay with Stripe & update wallet
  Future<void> payNow(BuildContext context) async {
    if (currentSelection.isEmpty) {
      _showSnack(context, "Select an amount first");
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final double amount = double.parse(currentSelection);

      // Stripe payment
      await StripeServices.makePayment(currentSelection);

      // Update wallet balance + add transaction
      walletServices.addMoney(amount);

      _showPaymentSuccessAnimation(context);
    } catch (e) {
      if (context.mounted) _showSnack(context, "Payment Failed");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearTransactions(BuildContext context) async {
  if (walletServices.getAllTransationModel().isEmpty) {
    _showSnack(context, "No recent transaction");
  } else {
    await walletServices.clearTrnsaction();
    _showSnack(context, "All transactions cleared", success: true);
        notifyListeners(); 

  }
}


  // Success Animation
  Future<void> _showPaymentSuccessAnimation(BuildContext context) async {
    if (!context.mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 180, maxHeight: 200),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Lottie.asset(
                    'assets/animation/SuccessCheck.json',
                    repeat: false,
                    width: 100,
                    height: 100,
                    fit: BoxFit.contain,
                    onLoaded: (composition) {
                      Future.delayed(
                        composition.duration + const Duration(seconds: 1),
                        () {
                          if (ctx.mounted) Navigator.of(ctx).pop();
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Payment Successful",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.green[700],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: success ? Colors.green : Colors.redAccent,
        content: Text(msg),
      ),
    );
  }
}
