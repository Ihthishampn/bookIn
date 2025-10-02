import 'package:flutter/material.dart';

class Textfieldcustom extends StatelessWidget {
  final TextInputType type;
  final TextEditingController controller;
  final String text;
  final IconData icon;
  final bool obst;
    final List<String>? autofillHints;
  const Textfieldcustom({
    super.key,
    required this.text,
    required this.icon,
    this.obst = false,
    required this.controller, required this.type, this.autofillHints,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
        autofillHints: autofillHints, // <-- suggest email
      controller: controller,
      obscureText: obst,
      keyboardType:type,
      decoration: InputDecoration(
        labelText: text,
        prefixIcon: Icon(icon),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
