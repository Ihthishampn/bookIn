import 'package:flutter/material.dart';

class WhatOffer extends StatelessWidget {
  const WhatOffer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF667EEA).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.apartment_rounded,
                                color: Color(0xFF667EEA),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "What this place offers",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                          ],
                        );
  }
}