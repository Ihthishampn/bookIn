import 'package:book_in/features/booking/provider/booking_provider.dart';
import 'package:flutter/material.dart';

class BookingCustomsWidgest extends StatelessWidget {
  final BookingProvider provider;
  final IconData icon;
  final int index;
  final String title;
  

  const BookingCustomsWidgest({
    super.key,
    required this.provider,
    required this.icon,
    required this.index, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final boxColor = Colors.grey.shade800.withOpacity(0.7);
    final highlightColor = Colors.blueAccent.withOpacity(0.9);
    final isSelected = provider.selectIndex == index;

    return GestureDetector(
      onTap: () => provider.setSelectIndex(index),
      child: Material(
        borderRadius: BorderRadius.circular(16.0),
        elevation: isSelected ? 8.0 : 4.0,
        shadowColor: isSelected ? Colors.blueAccent : Colors.black54,
        child: Container(
          height: 200,
          width: MediaQuery.of(context).size.width / 2.4,
          decoration: BoxDecoration(
            color: isSelected ? highlightColor : boxColor,
            borderRadius: BorderRadius.circular(16.0),
            gradient: isSelected
                ? LinearGradient(
                    colors: [Colors.blueAccent, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 50, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
