
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_in/features/deatails_page/provider/datePickerProvider.dart';

class GuestSelector extends StatelessWidget {
  const GuestSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Datepickerprovider>();

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(6, (index) {
        int guestNum = index + 1;
        bool isSelected = provider.guest == guestNum;

        return GestureDetector(
          onTap: () {
            context.read<Datepickerprovider>().setGuest(guestNum, context);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    )
                  : null,
              color: isSelected ? null : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : const Color(0xFF667EEA).withOpacity(0.3),
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF667EEA).withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Text(
              guestNum.toString(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFF1A1A1A),
              ),
            ),
          ),
        );
      }),
    );
  }
}