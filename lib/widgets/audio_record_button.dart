import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';

/// Audio recording button with three states: idle, recording, processing
/// Large circular design for easy tapping
class AudioRecordButton extends StatelessWidget {
  final RecordingState state;
  final VoidCallback onTap;

  const AudioRecordButton({
    super.key,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color buttonColor;
    IconData icon;
    String label;
    
    switch (state) {
      case RecordingState.idle:
        buttonColor = AppColors.primaryBlue;
        icon = Icons.mic_rounded;
        label = 'Tap to record';
        break;
      case RecordingState.recording:
        buttonColor = AppColors.accentGreen;
        icon = Icons.stop_rounded;
        label = 'Recording...';
        break;
      case RecordingState.processing:
        buttonColor = AppColors.accentOrange;
        icon = Icons.hourglass_empty_rounded;
        label = 'Processing...';
        break;
    }

    return Column(
      children: [
        GestureDetector(
          onTap: state == RecordingState.processing ? null : onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: buttonColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(
                    buttonColor.red,
                    buttonColor.green,
                    buttonColor.blue,
                    0.4,
                  ),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Pulsing animation for recording state
                if (state == RecordingState.recording)
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.8, end: 1.2),
                    duration: const Duration(milliseconds: 800),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color.fromRGBO(255, 255, 255, 0.5),
                              width: 3,
                            ),
                          ),
                        ),
                      );
                    },
                    onEnd: () {
                      // Loop animation
                    },
                  ),
                
                // Icon
                Icon(
                  icon,
                  size: 48,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          label,
          style: AppTextStyles.body.copyWith(
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }
}

/// Recording state enum
enum RecordingState {
  idle,
  recording,
  processing,
}
