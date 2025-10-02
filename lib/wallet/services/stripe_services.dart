import 'dart:convert';
import 'package:book_in/core/constatnts_key.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeServices {
  static Future<Map<String, dynamic>> createPaymentIntent(
      String amount, String currency) async {
    final body = {
      'amount': (int.parse(amount) * 100).toString(),
      'currency': currency,
      'payment_method_types[]': 'card',
    };

    final url = Uri.parse('https://api.stripe.com/v1/payment_intents');

    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $secrectKey',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: body,
    );

    return jsonDecode(response.body);
  }

 static Future<void> makePayment(String amount) async {
  try {
    final paymentIntent = await createPaymentIntent(amount, 'usd');

    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: paymentIntent['client_secret'],
        style: ThemeMode.light,
        merchantDisplayName: 'Test App',
      ),
    );

    await Stripe.instance.presentPaymentSheet();
  } on StripeException catch (e) {
    // User canceled or payment failed
    print("Payment canceled or failed: ${e.error.localizedMessage}");
    throw Exception("Payment Failed");
  } catch (e) {
    print("Other error: $e");
    throw Exception("Payment Failed");
  }
}

}
