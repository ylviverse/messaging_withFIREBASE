import 'package:flutter/material.dart';

class MyColor{
  //static or solid syntax color
  static const Color primary = Color(0xFF00809D);
  static const Color khaki= Color(0xFFFCF8DD);
  static const Color yellow= Color(0xFFFFD700);
  static const Color darkerYellow= Color(0xFFD3AF37);
  static const Color lightGreen = Color(0xFFB2E4B2);
  static const Color grey = Colors.grey;

  //gradients syntax
  static const LinearGradient soft = LinearGradient(
    colors: [Color(0xFF3E5F44), Color(0xFFE8FFD7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

