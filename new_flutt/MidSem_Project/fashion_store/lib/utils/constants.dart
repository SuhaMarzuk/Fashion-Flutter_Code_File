import 'package:flutter/material.dart';

class AppColors {
  // Dark Theme with Rich Black Background
  static const Color primary = Color(0xFFE5E5E5); // Light Gray for text
  static const Color secondary = Color(0xFFCCCCCC); // Lighter Gray
  static const Color accent = Color(0xFF4682B4); // Steel Blue accent
  static const Color highlight = Color(0xFF4682B4); // Steel Blue highlight
  static const Color background = Color(0xFF1C1C1C); // Rich Black background
  static const Color surface = Color(0xFF2A2A2A); // Dark Gray for cards
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Color(0xFF888888);
  static const Color lightGrey = Color(0xFFAAAAAA);
  static const Color success = Color(0xFF4682B4);
  static const Color warning = Color(0xFFFFB74D);
  static const Color error = Color(0xFFFF4444);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Color(0xFFE5E5E5), // Light Gray
  );

  static const TextStyle subheading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Color(0xFFE5E5E5), // Light Gray
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: Color(0xFFAAAAAA), // Light Gray
  );

  static const TextStyle bodyBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Color(0xFFE5E5E5), // Light Gray
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Color(0xFF1C1C1C), // Rich Black for button text
  );

  static const TextStyle price = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Color(0xFF4682B4), // Steel Blue
  );
}
