import 'package:flutter/material.dart';

class AppWidget {
  static whiteTextStyle(double size) {
    return TextStyle(
      fontSize: size,
      color: Colors.white,
      fontWeight: FontWeight.w500,
    );
  }

  static normalTextStyle(double size) {
    return TextStyle(
      fontSize: size,
      color: Colors.black,
      fontWeight: FontWeight.w500,
    );
  }

  static normalTextfontStyle(double size) {
    return TextStyle(
      fontSize: size,
      color: Colors.black,
      fontWeight: FontWeight.w400,
    );
  }

  static headinStyle(double size) {
    return TextStyle(
      fontSize: size,
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );
  }

  static blueStyleText(double size) {
    return TextStyle(
      fontSize: size,
      color: const Color.fromARGB(255, 84, 128, 163),
      fontWeight: FontWeight.bold,
    );
  }
}
