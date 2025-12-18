import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/audio_record_button.dart';
import '../widgets/image_picker_tile.dart';

/// Add Memory screen for capturing memory input
/// Supports text, voice, and image input
class AddMemoryScreen extends StatefulWidget {
  const AddMemoryScreen({super.key});

  @override
  State<AddMemoryScreen> createState() => _AddMemoryScreenState();
}

class _AddMemoryScreenState extends State<AddMemoryScreen> {
  final TextEditingController _textController = TextEditingController();
  RecordingState _recordingState = RecordingState.idle;
  String? _imagePath;
  
  bool get _hasInput =>
      _textController.text.isNotEmpty ||
      _recordingState == RecordingState.recording ||
      _imagePath != null;

  void _toggleRecording() {
    setState(() {
      if (_recordingState == RecordingState.idle) {
        _recordingState = RecordingState.recording;
      } else if (_recordingState == RecordingState.recording) {
        _recordingState = RecordingState.processing;
        // Simulate processing
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _recordingState = RecordingState.idle;
            });
          }
        });
      }
    });
  }

  void _saveMemory() {
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Memory saved successfully! 🎉',
          style: AppTextStyles.body.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
    
    // Clear inputs
    setState(() {
      _textController.clear();
      _recordingState = RecordingState.idle;
      _imagePath = null;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Add a Memory',
                style: AppTextStyles.heading.copyWith(
                  color: AppColors.textDark,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Type, speak, or take a photo',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textLight,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Text input
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadowColor,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _textController,
                  maxLines: 6,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Type what happened…',
                    hintStyle: AppTextStyles.body.copyWith(
                      color: const Color.fromRGBO(138, 138, 138, 0.6),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(20),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Voice recorder
              Center(
                child: AudioRecordButton(
                  state: _recordingState,
                  onTap: _toggleRecording,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Image picker
              ImagePickerTile(
                onImageSelected: (path) {
                  setState(() {
                    _imagePath = path;
                  });
                },
              ),
              
              const SizedBox(height: 40),
              
              // Save button
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: 'Save Memory',
                  icon: Icons.check_rounded,
                  onPressed: _hasInput ? _saveMemory : null,
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
