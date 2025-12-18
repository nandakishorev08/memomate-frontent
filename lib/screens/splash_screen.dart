import 'package:flutter/material.dart';
import 'dart:async';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import 'home_screen.dart';

/// Splash screen with calm entry point
/// Auto-transitions to Home after 2 seconds
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Auto-transition after 2 seconds
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.splashGradient,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo icon - using brain emoji as placeholder
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadowColor,
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    '🧠',
                    style: TextStyle(fontSize: 60),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // App name
              Text(
                'MemoMate',
                style: AppTextStyles.heading.copyWith(
                  fontSize: 40,
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Tagline
              Text(
                'Your daily memory companion',
                style: AppTextStyles.body.copyWith(
                  color: const Color.fromRGBO(74, 74, 74, 0.8),
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
