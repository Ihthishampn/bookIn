import 'package:flutter/material.dart';

class AmountSelectWidget extends StatelessWidget {
  final String amount;
  final bool isSelected;
  final VoidCallback ontap;
  const AmountSelectWidget({
    super.key,
    required this.amount,
    required this.ontap,required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 17, horizontal: 33),
        decoration: BoxDecoration(
          color:  isSelected ? Colors.green :Colors.blueGrey,

          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          amount,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
