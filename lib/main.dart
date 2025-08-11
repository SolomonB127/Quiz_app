/// Entry point for the Flutter Quiz application.
/// This file initializes the app and sets up the root widget, which is the Quiz widget.
/// All navigation and UI logic are handled in the Quiz widget and its children.
library;
import 'package:flutter/material.dart';
import 'package:flutter_application_2/quiz.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Quiz();
  }
}
