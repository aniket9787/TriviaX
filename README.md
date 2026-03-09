
```markdown
# 🎯 TriviaX - Knowledge Quiz Application

<div align="center">
  <img src="assets/images/logo.png" alt="TriviaX Logo" width="120"/>

[![Flutter](https://img.shields.io/badge/Flutter-3.16+-blue.svg?style=flat-square&logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.2+-blue.svg?style=flat-square&logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![Release](https://img.shields.io/github/v/release/aniket9787/TriviaX?style=flat-square&color=blue)](https://github.com/aniket9787/TriviaX/releases)
[![Downloads](https://img.shields.io/github/downloads/aniket9787/TriviaX/total?style=flat-square&color=brightgreen)](https://github.com/aniket9787/TriviaX/releases)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](https://github.com/aniket9787/TriviaX/pulls)

**A modern, feature-rich quiz application built with Flutter**

Test your knowledge with real-time API questions or challenge yourself with custom quizzes created by admins. TriviaX combines engaging gameplay with a professional UI and smooth user experience.

</div>

---

## 📱 Download the App

**⬇️ Download APK v1.0.0:** [https://github.com/aniket9787/TriviaX/releases/download/v1.0.0/app-release.apk](https://github.com/aniket9787/TriviaX/releases/download/v1.0.0/app-release.apk)

- **Version:** `v1.0.0`
- **Size:** ~15 MB
- **Min Android:** 5.0 (API 21)
- **Downloads:** [![Downloads](https://img.shields.io/github/downloads/aniket9787/TriviaX/v1.0.0/total?style=flat-square&color=brightgreen)](https://github.com/aniket9787/TriviaX/releases/download/v1.0.0/app-release.apk)

[View All Releases](https://github.com/aniket9787/TriviaX/releases)

---

## ✨ Key Features

**🎮 For Users:**
- **Difficulty Levels:** Easy, Medium, Hard
- **Real-Time API:** Fresh questions every time
- **3 Hearts System:** Game-like experience
- **Scoring System:** +10 correct, -5 skip
- **Visual Feedback:** Green ✓ / Red ✗
- **Celebrations:** Confetti for high scores
- **Dark/Light Mode:** Toggle theme support

**👑 For Admins:**
- **Admin Panel:** Create custom quizzes
- **Multiple Correct Answers:** Support for complex questions
- **Full CRUD:** Create, Edit, Delete questions
- **Up to 10 Questions:** Configurable limit
- **Admin Password:** `admin123`

---

## 🚀 Quick Start Guide

### For Users

1. **Download** the APK from the link above
2. **Install** the APK on your Android device
3. **Open** the TriviaX app
4. **Choose** a difficulty: Easy, Medium, or Hard
5. **Answer** questions and have fun!

### For Admins

1. **Tap** the person icon in the top-right corner
2. **Enter** password: `admin123`
3. **Access** the Admin Dashboard
4. **Create** custom questions (up to 10)
5. **Play** your custom quizzes from the home screen

---

## 🏗️ Project Architecture

```
lib/
├── core/                 # Core functionality
│   ├── providers/        # Global providers (theme)
│   ├── theme/            # Light & Dark themes
│   └── utils/            # Routing & utilities
│
├── features/             # Feature modules
│   ├── auth/             # Admin authentication
│   │   ├── providers/    # Auth state management
│   │   └── screens/      # Login screen
│   │
│   ├── quiz/             # Quiz functionality
│   │   ├── models/       # Question models
│   │   ├── providers/    # Quiz state management
│   │   ├── screens/      # Quiz & result screens
│   │   └── widgets/      # Life indicator, option cards
│   │
│   ├── admin/            # Admin features
│   │   ├── models/       # Custom question models
│   │   ├── providers/    # Admin state management
│   │   └── screens/      # Dashboard & creation screens
│   │
│   └── settings/         # Settings screen
│       └── screens/      # Settings UI
│
└── shared/               # Shared resources
└── models/           # Shared data models
```

---

## 🛠️ Technologies Used

- **[Flutter](https://flutter.dev)** - Frontend UI framework
- **[Dart](https://dart.dev)** - Programming language
- **[Riverpod](https://riverpod.dev)** - State management
- **[GoRouter](https://pub.dev/packages/go_router)** - Navigation & routing
- **[HTTP](https://pub.dev/packages/http)** - API integration
- **[SharedPreferences](https://pub.dev/packages/shared_preferences)** - Local storage
- **[Confetti](https://pub.dev/packages/confetti)** - Celebration animations
- **[Google Fonts](https://pub.dev/packages/google_fonts)** - Typography (Poppins)
- **[Trivia API](https://the-trivia-api.com/)** - Real-time questions

---

## 📊 API Integration

The app fetches questions from the Trivia API:

```
https://the-trivia-api.com/api/questions?limit=10&difficulty=easy
```

**Each question includes:**
- 1 correct answer
- 3 incorrect answers
- Category & difficulty tags
- Automatic option shuffling

---

## ✅ Features Checklist

- [x] Difficulty-based quiz system (Easy/Medium/Hard)
- [x] Real-time API integration
- [x] Admin quiz creation (up to 10 questions)
- [x] Multiple correct answers support
- [x] User & Admin modes
- [x] Custom quiz play mode
- [x] Scoring system (+10 correct, -5 skip)
- [x] Life-based gameplay (3 hearts)
- [x] Visual answer feedback (Green/Red)
- [x] Result screen with confetti
- [x] Light & Dark mode support
- [x] Professional UI/UX design

---

## 🔧 Building from Source

### Prerequisites
- Flutter SDK (3.16 or higher)
- Dart SDK (3.2 or higher)
- Android Studio / VS Code

### Steps

```bash
# Clone the repository
git clone https://github.com/aniket9787/TriviaX.git
cd TriviaX

# Install dependencies
flutter pub get

# Generate app icons (optional)
flutter pub run flutter_launcher_icons

# Run the app
flutter run

# Build release APK
flutter build apk --release

# The APK will be generated at:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## 📥 Download Options

| Version | Download Link | Size | Downloads |
|---------|--------------|------|-----------|
| v1.0.0 | [app-release.apk](https://github.com/aniket9787/TriviaX/releases/download/v1.0.0/app-release.apk) | ~15 MB | [![Downloads](https://img.shields.io/github/downloads/aniket9787/TriviaX/v1.0.0/total?style=flat-square&color=brightgreen)](https://github.com/aniket9787/TriviaX/releases/download/v1.0.0/app-release.apk) |

[All Releases](https://github.com/aniket9787/TriviaX/releases) | [Latest Release](https://github.com/aniket9787/TriviaX/releases/latest)

---



**Aniket**
- GitHub: [@aniket9787](https://github.com/aniket9787)
- Project Link: [https://github.com/aniket9787/TriviaX](https://github.com/aniket9787/TriviaX)

---

