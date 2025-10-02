import 'package:flutter/material.dart';

class Appbartitle extends StatelessWidget {
  const Appbartitle({super.key});

  @override
  Widget build(BuildContext context) {
    return  ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ).createShader(bounds),
          child: const Text(
            "BOOKINGS",
            style: TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        );
  }
}