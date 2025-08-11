
/// This file defines the AnswerButton widget, a reusable button component for displaying
/// answer options in the quiz. It takes the answer text and a callback for when the button
/// is pressed. The button is styled to match the application's theme.
library;
import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onSelectAnswer,
  });

  final String answerText;
  final void Function() onSelectAnswer;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onSelectAnswer,
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blueAccent,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      ),
      child: Text(answerText, textAlign: TextAlign.center),
    );
  }
}
