import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';

/// Action card widget with icon and label for main actions
/// Designed with large tap targets and clear visual feedback
class ActionCard extends StatelessWidget {
  final String label;
  final String emoji;
  final VoidCallback onTap;
  final Color? backgroundColor;

  const ActionCard({
    super.key,
    required this.label,
    required this.emoji,
    required this.onTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.cardBackground,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Large emoji icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(107, 155, 209, 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    emoji,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              
              // Label text
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.cardLabel.copyWith(
                    color: AppColors.textDark,
                  ),
                ),
              ),
              
              // Arrow indicator
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 20,
                color: AppColors.textLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
