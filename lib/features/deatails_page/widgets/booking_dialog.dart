
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BookingDialog {
  static Future<void> show(BuildContext context, bool success) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 200, maxHeight: 220),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: success
                      ? Lottie.asset(
                          'assets/animation/SuccessCheck.json',
                          repeat: false,
                          width: 100,
                          height: 100,
                          fit: BoxFit.contain,
                          onLoaded: (composition) {
                            Future.delayed(composition.duration, () {
                              if (context.mounted) {
                                Navigator.of(context).pop();
                              }
                            });
                          },
                        )
                      : Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.error_outline_rounded,
                            size: 60,
                            color: Colors.red[400],
                          ),
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  success ? "Booking Successful!" : "Insufficient Balance",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: success ? Colors.green[700] : Colors.red[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                if (!success) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Please add funds to your wallet',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF667EEA),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      "OK",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}