import 'package:book_in/features/booking/presentation/booking_screen.dart';
import 'package:book_in/features/entry/provider/nav_provider.dart';
import 'package:book_in/features/home/presentation/home.dart';
import 'package:book_in/features/profile/presentation/profile_screen.dart';
import 'package:book_in/wallet/presentation/wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:provider/provider.dart';

class EntryScreen extends StatelessWidget {
  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print("nav page is rebuilded");
    final providernav = Provider.of<NavProvider>(context, listen: false);
    final List pages = [
      Homepage(),
      BookingScreen(),
      WalletScreen(),
      ProfileScreen(),
    ];
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Consumer<NavProvider>(
        builder: (context, value, child) {
          return pages[value.currentIndexNavBar];
        },
      ),

      // navigatio bar
      bottomNavigationBar: SafeArea(
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.03,
            vertical: size.height * 0.017,
          ),
          child: GNav(
            selectedIndex: providernav.currentIndexNavBar,
            onTabChange: (index) {
              providernav.navIndexTracking(index);
            },

            tabBackgroundColor: const Color.fromARGB(255, 81, 123, 154),
            tabBorderRadius: 14.0,
            gap: 4,
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.012,
            ),
            activeColor: Colors.white,
            color: const Color.fromARGB(255, 50, 49, 49),
            backgroundColor: Colors.white,
            tabs: const [
              GButton(icon: Icons.home, text: 'Home'),
              GButton(icon: Icons.assignment, text: 'Booking'),
              GButton(icon: Icons.wallet, text: 'Wallet'),
              GButton(icon: Icons.account_circle, text: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }
}
