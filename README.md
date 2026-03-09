
```markdown
# TriviaX

A quiz app built with Flutter that pulls questions from a trivia API and lets admins create custom quizzes.

![Flutter](https://img.shields.io/badge/Flutter-3.16+-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.2+-blue?logo=dart)
![License](https://img.shields.io/badge/license-MIT-green)
[![Download](https://img.shields.io/github/v/release/aniket9787/TriviaX?color=blue&label=download)](https://github.com/aniket9787/TriviaX/releases/tag/v1.0.0)

---

## Download APK

**[Download v1.0.0 APK](https://github.com/aniket9787/TriviaX/releases/tag/v1.0.0)** (15MB, Android 5.0+)

Click the link above, then download the APK file from the release page.

[View all releases](https://github.com/aniket9787/TriviaX/releases)

---

## Features

**For users:**
- Three difficulty levels: Easy, Medium, Hard
- Real-time questions from Trivia API
- 3 lives per game, lose one on wrong answer
- +10 points for correct, -5 for skipping
- Green highlight for correct, red for wrong
- Confetti celebration for scores 70%+
- Dark/light mode toggle

**For admins:**
- Create custom quizzes (up to 10 questions)
- Add 4 options per question
- Mark multiple correct answers
- Edit or delete questions anytime
- Admin password: `admin123`

---

## How to Use

**To play:**
1. Go to [Releases](https://github.com/aniket9787/TriviaX/releases/tag/v1.0.0)
2. Download the APK file
3. Install on your Android device
4. Open the app
5. Choose Easy, Medium, or Hard
6. Start answering

**To create quizzes:**
1. Tap person icon in top-right
2. Enter password: `admin123`
3. Go to Admin Dashboard
4. Click "Create New" to add questions
5. Custom quiz appears on home screen

---

## Project Structure

```
lib/
├── core/
│   ├── providers/     # Theme provider
│   ├── theme/         # Light/dark themes
│   └── utils/         # Router setup
├── features/
│   ├── auth/          # Admin login
│   │   ├── providers/
│   │   └── screens/
│   ├── quiz/          # Main quiz feature
│   │   ├── models/
│   │   ├── providers/
│   │   ├── screens/
│   │   └── widgets/
│   ├── admin/         # Custom quiz builder
│   │   ├── models/
│   │   ├── providers/
│   │   └── screens/
│   └── settings/      # Dark mode toggle
│       └── screens/
└── shared/
└── models/
```

---

## Built With

- Flutter & Dart
- Riverpod (state management)
- GoRouter (navigation)
- HTTP (API calls)
- SharedPreferences (local storage)
- Confetti (celebrations)
- Google Fonts
- Trivia API: https://the-trivia-api.com/

---

## API Details

```
https://the-trivia-api.com/api/questions?limit=10&difficulty=easy
```

Each question includes:
- 1 correct answer
- 3 incorrect answers
- Category and difficulty
- Options shuffled automatically

---

## Build From Source

```bash
git clone https://github.com/aniket9787/TriviaX.git
cd TriviaX
flutter pub get
flutter run

# Build APK
flutter build apk --release
# APK location: build/app/outputs/flutter-apk/app-release.apk
```

---

## Download

| Version | Download Page | Size |
|---------|---------------|------|
| v1.0.0 | [Release Page](https://github.com/aniket9787/TriviaX/releases/tag/v1.0.0) | ~15 MB |

---


**Aniket**
- GitHub: [@aniket9787](https://github.com/aniket9787)
- Project: [github.com/aniket9787/TriviaX](https://github.com/aniket9787/TriviaX)

---

⭐ Star this repo if you found it useful
```
