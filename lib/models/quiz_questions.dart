/// quiz_questions.dart
///
/// This file defines the QuizQuestion class, which represents a single quiz question and its possible answers.
/// It includes a method to return a shuffled list of answers for randomized display. Used as the data model for quiz questions.
class QuizQuestion {
  final String question;
  final List<String> answers;

  const QuizQuestion(this.question, this.answers);

  List<String> getShuffledAnswers() {
    // Create a copy of the answers list and shuffle it to return a random order
    // This ensures that the original order of answers is not modified.
    // The shuffle method is called on the copied list to randomize the order of answers.
    final shuffledAnswers = List<String>.from(answers);
    shuffledAnswers.shuffle();
    return shuffledAnswers;
  }
}
