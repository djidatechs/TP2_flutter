import 'package:equatable/equatable.dart';
import '../models/question.dart';

class QuizState extends Equatable {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int score;
  final bool isQuizFinished;

  const QuizState({
    required this.questions,
    required this.currentQuestionIndex,
    required this.score,
    required this.isQuizFinished,
  });

  factory QuizState.initial() {
    return QuizState(
      questions: [
        Question(questionText: "La France est en Europe ?", isCorrect: true, imagePath: 'assets/images/france.jpg'),
        Question(questionText: "Le ciel est vert ?", isCorrect: false, imagePath: 'assets/images/ciel.jpg'),
        Question(questionText: "Flutter est développé par Google ?", isCorrect: true, imagePath: 'assets/images/Flutter.jpg'),
        Question(questionText: "La terre est plate ?", isCorrect: false, imagePath: 'assets/images/terre.webp'),
      ],
      currentQuestionIndex: 0,
      score: 0,
      isQuizFinished: false,
    );
  }

  QuizState copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    int? score,
    bool? isQuizFinished,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      isQuizFinished: isQuizFinished ?? this.isQuizFinished,
    );
  }

  @override
  List<Object> get props => [questions, currentQuestionIndex, score, isQuizFinished];
}
