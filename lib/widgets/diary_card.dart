import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';

/// Diary card for displaying daily summaries
/// Large readable font with optional text-to-speech play button
class DiaryCard extends StatelessWidget {
  final String content;
  final String date;
  final VoidCallback? onPlayAudio;

  const DiaryCard({
    super.key,
    required this.content,
    required this.date,
    this.onPlayAudio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with date and play button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: AppTextStyles.subheading.copyWith(
                  color: AppColors.textDark,
                ),
              ),
              if (onPlayAudio != null)
                IconButton(
                  onPressed: onPlayAudio,
                  icon: const Icon(Icons.volume_up_rounded),
                  iconSize: 28,
                  color: AppColors.primaryBlue,
                  tooltip: 'Play audio',
                ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Diary content
          Text(
            content,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
