import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/diary_card.dart';

/// Daily Diary screen for viewing summarized memories
/// Scroll-only, no editing functionality
class DailyDiaryScreen extends StatelessWidget {
  const DailyDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    final dateFormat = DateFormat('EEEE, MMMM d');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          color: AppColors.textDark,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Your Daily Diary',
          style: AppTextStyles.subheading.copyWith(
            color: AppColors.textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Today's diary
              Text(
                'Today',
                style: AppTextStyles.heading.copyWith(
                  color: AppColors.textDark,
                  fontSize: 24,
                ),
              ),
              
              const SizedBox(height: 16),
              
              DiaryCard(
                date: dateFormat.format(today),
                content: "This morning, you woke up feeling refreshed after a good night's sleep. "
                    "You had a healthy breakfast with oatmeal and berries, which gave you energy "
                    "for the day.\n\n"
                    "Around noon, you took a pleasant walk in the neighborhood park. The weather "
                    "was beautiful, and you enjoyed watching the birds and saying hello to your "
                    "neighbors.\n\n"
                    "In the afternoon, you spent some quiet time reading your favorite book and "
                    "listening to music. It was a peaceful and relaxing day.",
                onPlayAudio: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Text-to-speech coming soon! 🔊',
                        style: AppTextStyles.body.copyWith(color: Colors.white),
                      ),
                      backgroundColor: AppColors.primaryBlue,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 32),
              
              // Yesterday's diary
              Text(
                'Yesterday',
                style: AppTextStyles.heading.copyWith(
                  color: AppColors.textDark,
                  fontSize: 24,
                ),
              ),
              
              const SizedBox(height: 16),
              
              DiaryCard(
                date: dateFormat.format(yesterday),
                content: "Yesterday was a wonderful day filled with meaningful connections. "
                    "You started your morning with a gentle yoga session, which helped you feel "
                    "centered and calm.\n\n"
                    "At lunchtime, you met your dear friend Sarah at the café downtown. You both "
                    "shared stories and laughed about old memories. She mentioned how much she "
                    "enjoys your company.\n\n"
                    "In the evening, you cooked a delicious dinner and watched your favorite TV show. "
                    "Before bed, you wrote in your journal about how grateful you felt for the day.",
                onPlayAudio: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Text-to-speech coming soon! 🔊',
                        style: AppTextStyles.body.copyWith(color: Colors.white),
                      ),
                      backgroundColor: AppColors.primaryBlue,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
