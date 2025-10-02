import 'package:flutter/material.dart';

class AbouthThisPlaceWidget extends StatelessWidget {
  const AbouthThisPlaceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF667EEA).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.info_outline_rounded,
                                color: Color(0xFF667EEA),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "About this place",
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