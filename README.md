# MemoMate - Your Daily Memory Companion 🧠

A Flutter mobile application designed to help elderly users manage and recall their daily memories through an accessible, voice-first interface.

## Features

- **Add Memories**: Capture memories via text, voice, or photos
- **Conversational Recall**: Chat with MemoMate to remember past events
- **Daily Diary**: View beautiful summaries of your day
- **Elderly-Friendly Design**: Large fonts, simple navigation, calming colors

## Design Philosophy

- 🎯 **Cognitive Simplicity**: Maximum 3 actions per screen
- 🎨 **Accessible UI**: Large fonts (18-28px) and thumb-friendly buttons (56px+)
- 🎙️ **Voice-First**: Prominent microphone buttons for easy voice input
- 💙 **Calming Colors**: Soft blue and lavender palette
- 😊 **Supportive Tone**: Friendly, not clinical

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android emulator or iOS simulator

### Installation

```bash
# Clone the repository or navigate to project directory
cd memomate

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Quick Run Commands

```bash
# Run on Android emulator
flutter run

# Run on web browser (for quick preview)
flutter run -d chrome

# Build APK for Android
flutter build apk --release

# Run tests
flutter test
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── constants/
│   ├── colors.dart              # Color palette
│   └── text_styles.dart         # Typography
├── widgets/                     # Reusable components
│   ├── primary_button.dart
│   ├── action_card.dart
│   ├── chat_bubble_user.dart
│   ├── chat_bubble_ai.dart
│   ├── audio_record_button.dart
│   ├── image_picker_tile.dart
│   └── diary_card.dart
└── screens/                     # App screens
    ├── splash_screen.dart
    ├── home_screen.dart
    ├── add_memory_screen.dart
    ├── chat_screen.dart
    └── daily_diary_screen.dart
```

## Dependencies

- `image_picker` - Camera and gallery access
- `provider` - State management
- `intl` - Date/time formatting
- `google_fonts` - Inter font family

## Screens

1. **Splash Screen** - Welcoming entry with auto-transition (2s)
2. **Home Screen** - Dashboard with 3 main actions
3. **Add Memory** - Multi-modal input (text, voice, photo)
4. **Chat Screen** - Conversational memory recall
5. **Daily Diary** - Beautiful day summaries

## Development Notes

### Frontend Only
This is a frontend prototype. AI responses and backend logic are simulated with demo data.

### Accessibility
- Minimum 18px font size
- 56px minimum button height
- High contrast colors
- Clear labels on all interactive elements

## Screenshots

_To be added: Add screenshots of each screen_

## Future Enhancements

- Backend API integration
- Real voice recording with speech-to-text
- Text-to-speech for diary playback
- Local data persistence
- Push notifications for reminders
- User authentication

## License

This project is part of a BTech coursework.

## Contact

For questions or support, please contact the development team.

---

**Built with ❤️ for those who need a gentle memory companion**
