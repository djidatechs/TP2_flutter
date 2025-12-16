import 'package:flutter/material.dart';
import '../models/question.dart';

/// Provider class that manages quiz state and logic
class QuizProvider with ChangeNotifier {
  // Quiz questions list
  final List<Question> _questions = [
    Question(
      questionText: "Flutter is developed by Google?",
      isCorrect: true,
      imagePath: 'assets/images/Flutter.jpg',
    ),
    Question(
      questionText: "France is in Europe?",
      isCorrect: true,
      imagePath: 'assets/images/france.jpg',
    ),
    Question(
      questionText: "The sky is green?",
      isCorrect: false,
      imagePath: 'assets/images/ciel.jpg',
    ),
    Question(
      questionText: "The Earth is flat?",
      isCorrect: false,
      imagePath: 'assets/images/terre.webp',
    ),
  ];

  // Quiz state variables
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isQuizFinished = false;

  // Getters for quiz state
  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  bool get isQuizFinished => _isQuizFinished;
  Question get currentQuestion => _questions[_currentQuestionIndex];
  double get progress => (_currentQuestionIndex + 1) / _questions.length;

  /// Checks the user's answer and updates quiz state
  void checkAnswer(bool userChoice) {
    if (_isQuizFinished) return;

    bool correctAnswer = _questions[_currentQuestionIndex].isCorrect;

    if (userChoice == correctAnswer) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
    } else {
      _isQuizFinished = true;
    }
    notifyListeners();
  }

  /// Resets the quiz to its initial state
  void resetQuiz() {
    _currentQuestionIndex = 0;
    _score = 0;
    _isQuizFinished = false;
    notifyListeners();
  }

  /// Gets the result message based on score percentage
  String getResultMessage() {
    double percentage = (_score / _questions.length) * 100;

    if (percentage >= 90) return "Excellent! 🎯";
    if (percentage >= 70) return "Great job! 👍";
    if (percentage >= 50) return "Good effort! 💪";
    return "Keep practicing! 📚";
  }
}