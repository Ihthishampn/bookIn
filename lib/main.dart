import 'package:book_in/core/constatnts_key.dart';
import 'package:book_in/features/auth/foreget_password/providers/passWord_provider.dart';
import 'package:book_in/features/auth/login/provider/login_provider.dart';
import 'package:book_in/features/auth/signUp/presentation/signUp_screen.dart';
import 'package:book_in/features/auth/signUp/provider/signUp_provider.dart';
import 'package:book_in/features/booking/provider/booking_provider.dart';
import 'package:book_in/features/booking/provider/firebase_boooking_provider.dart';
import 'package:book_in/features/deatails_page/provider/datePickerProvider.dart';
import 'package:book_in/features/deatails_page/provider/detail_booking_provider.dart';
import 'package:book_in/features/deatails_page/provider/detail_image.dart';
import 'package:book_in/features/entry/ENTRY_bottom_navigationbar/bottom_nav_bar.dart';
import 'package:book_in/features/entry/provider/nav_provider.dart';
import 'package:book_in/features/home/provider/hotel_provider.dart';
import 'package:book_in/features/home/provider/nameGetProvider.dart';
import 'package:book_in/firebase_options.dart';
import 'package:book_in/wallet/model/wallet_model.dart';
import 'package:book_in/wallet/provider/wallet_stripe_provider.dart';
import 'package:book_in/wallet/services/wallet_hive_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Stripe.publishableKey = publishKey;
  await Hive.initFlutter();

  // reg adapter of hive

  Hive.registerAdapter(TransactionModelAdapter());

  // open box

  final walletBox = await Hive.openBox('walletBox');
    final transactionBox = await Hive.openBox<TransactionModel>('transactionBox');


    final walletServices = WalletServices(walletBox: walletBox, transactionBox: transactionBox);

  runApp( MyApp(wallet: walletServices,));
}

class MyApp extends StatelessWidget {
  final WalletServices wallet;
  const MyApp({super.key, required this.wallet});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PageIndexProvider()),
        ChangeNotifierProvider(create: (context) => NavProvider()),
        ChangeNotifierProvider(create: (context) => SignupProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),
        ChangeNotifierProvider(create: (context) => PasswordProvider()),
        ChangeNotifierProvider(create: (context) => Datepickerprovider()),
        ChangeNotifierProvider(create: (context) => BookingProvider()),
        ChangeNotifierProvider(create: (context) => BookingProvidercus()),
        ChangeNotifierProvider(create: (context) => FirebaseBoookingProvider()),
        ChangeNotifierProvider(create: (context) => Namegetprovider()),
        ChangeNotifierProvider(create: (context) => HotelProvider()),
        ChangeNotifierProvider(
          create: (context) => WalletStripeProvider(walletServices: wallet ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator(); // loading
            } else if (snapshot.hasData) {
              return EntryScreen();
            } else {
              return SignupScreen();
            }
          },
        ),
      ),
    );
  }
}
