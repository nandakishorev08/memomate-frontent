import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// MemoMate Text Styles
/// Optimized for elderly users with large, readable fonts
class AppTextStyles {
  // Base font family - using Inter for clarity and readability
  static String get _fontFamily => GoogleFonts.inter().fontFamily!;
  
  // Heading styles
  static TextStyle heading = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
  );
  
  static TextStyle subheading = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.3,
  );
  
  // Body text - large for accessibility
  static TextStyle body = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
  
  static TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );
  
  // Button text
  static TextStyle button = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );
  
  // Chat bubble text
  static TextStyle chatBubble = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  
  // Greeting text
  static TextStyle greeting = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );
  
  // Card label
  static TextStyle cardLabel = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );
  
  // Small text (for hints, labels)
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
}
