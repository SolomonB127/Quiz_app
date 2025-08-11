# Flutter Quiz App

A simple, interactive quiz application built with Flutter. This app demonstrates the use of state management, custom widgets, and navigation in Flutter. It is designed as a learning project for beginners to understand the basics of Flutter development.

## Features

- Welcome screen with a custom logo and start button
- Multiple-choice questions with shuffled answers
- Real-time feedback on selected answers
- Results summary with correct/incorrect answers highlighted
- Option to restart the quiz
- Responsive and modern UI

## Screenshots

| Welcome Screen | Question Screen | Results Screen |
|:-------------:|:--------------:|:--------------:|
| ![Welcome](/assets/screenshots/welcome.png) | ![Question](/assets/screenshots/question.png) | ![Results](/assets/screenshots/results.png) |

## Demo

You can try the app live on [Appetize.io](https://appetize.io/).<br>
👉 [**Click here to launch the demo**](https://appetize.io/app/demo-link-placeholder)

<!-- > **Note:** Replace the above link with your actual Appetize.io demo URL. -->

## Getting Started

1. **Clone the repository:**
   ```sh
   git clone https://github.com/SolomonB127/Quiz_app.git
   cd flutter-quiz-app
   ```
2. **Install dependencies:**
   ```sh
   flutter pub get
   ```
3. **Run the app:**
   ```sh
   flutter run
   ```

## Folder Structure

- `lib/` - Main source code
  - `main.dart` - Entry point
  - `quiz.dart` - Main quiz logic and navigation
  - `question_screen.dart` - Question UI
  - `results_screen.dart` - Results UI
  - `welcome_screen.dart` - Welcome UI
  - `answer_button.dart` - Custom answer button widget
  - `data/questions.dart` - List of quiz questions
  - `models/` - Data models

## Customization

- Add or edit questions in `lib/data/questions.dart`.
- Update the logo in `assets/images/quiz-logo.png`.
- Modify UI styles in the respective widget files.

## Dependencies

- [Flutter](https://flutter.dev/)
- [google_fonts](https://pub.dev/packages/google_fonts)

## License

MIT License

---

> _For questions or feedback, open an issue or contact the author._