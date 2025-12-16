import 'package:equatable/equatable.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object> get props => [];
}

class StartQuiz extends QuizEvent {}

class AnswerQuestion extends QuizEvent {
  final bool isCorrect;

  const AnswerQuestion(this.isCorrect);

  @override
  List<Object> get props => [isCorrect];
}

class ResetQuiz extends QuizEvent {}
