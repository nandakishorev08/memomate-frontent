import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/action_card.dart';
import 'add_memory_screen.dart';
import 'chat_screen.dart';
import 'daily_diary_screen.dart';

/// Home screen - primary dashboard
/// Displays greeting and three main action cards
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    String greeting;
    
    if (hour < 12) {
      greeting = 'Good morning';
    } else if (hour < 17) {
      greeting = 'Good afternoon';
    } else {
      greeting = 'Good evening';
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Greeting text
              Text(
                '$greeting 👋',
                style: AppTextStyles.greeting.copyWith(
                  color: AppColors.textDark,
                ),
              ),
              
              const SizedBox(height: 12),
              
              Text(
                'How can I help you remember today?',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textLight,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Main action cards
              ActionCard(
                emoji: '➕',
                label: 'Add a Memory',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const AddMemoryScreen(),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              ActionCard(
                emoji: '💬',
                label: 'Ask MemoMate',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ChatScreen(),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              ActionCard(
                emoji: '📖',
                label: "Today's Diary",
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const DailyDiaryScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
