
/// This file defines the QuestionScreen widget, which displays quiz questions and answer options.
/// It manages the current question index and handles user answer selection, passing the selected
/// answer back to the parent widget via a callback. The UI is styled and uses the Google Fonts package.
library;
import 'package:flutter/material.dart';
import 'package:flutter_application_2/answer_button.dart';
import 'package:flutter_application_2/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, required this.onSelectAnswer});

  // This is a callback function that will be called when an answer is selected.
  // It takes a String parameter which represents the selected answer.
  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  var currentQuestionIndex = 0;

  // This variable holds the index of the current question being displayed.
  // It starts at 0, which means the first question will be shown initially.
  void nextQuestion(String selectedAnswer) {
    widget.onSelectAnswer(
      selectedAnswer,
    ); // Call the callback function to handle the selected answer.
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion =
        questions[currentQuestionIndex]; // This retrieves the current question based on the index.
    return Container(
      margin: const EdgeInsets.all(40.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.question,
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20.0),
            ...currentQuestion.getShuffledAnswers().map((answer) {
              return AnswerButton(
                answerText: answer,
                onSelectAnswer: () => nextQuestion(answer),
              );
            }),
          ],
        ),
      ),
    );
  }
}
