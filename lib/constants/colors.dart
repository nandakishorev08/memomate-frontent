import 'package:flutter/material.dart';

/// MemoMate Color Scheme
/// Designed for elderly users with soft, calming colors
class AppColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF6B9BD1); // Soft Blue
  static const Color secondaryLavender = Color(0xFFB8A4D4); // Lavender/Pastel Purple
  
  // Background Colors
  static const Color background = Color(0xFFF7F7F7); // Off-white
  static const Color cardBackground = Colors.white;
  
  // Text Colors
  static const Color textDark = Color(0xFF4A4A4A); // Dark Gray (not black)
  static const Color textLight = Color(0xFF8A8A8A);
  
  // Accent Colors
  static const Color accentGreen = Color(0xFF7CC9A9); // Success/Recording
  static const Color accentOrange = Color(0xFFFFB166); // Warning/Processing
  
  // Shadow
  static const Color shadowColor = Color.fromARGB(20, 0, 0, 0); // ~0.08 opacity
  
  // Gradient for splash screen
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFE8F0F8), // Light blue
      Color(0xFFEDE7F6), // Light lavender
    ],
  );
}
