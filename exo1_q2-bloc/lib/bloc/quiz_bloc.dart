import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  QuizBloc() : super(QuizState.initial()) {
    on<AnswerQuestion>(_onAnswerQuestion);
    on<ResetQuiz>(_onResetQuiz);
  }

  void _onAnswerQuestion(AnswerQuestion event, Emitter<QuizState> emit) {
    if (state.isQuizFinished) return;

    int newScore = state.score;
    bool correctAnswer = state.questions[state.currentQuestionIndex].isCorrect;

    if (event.isCorrect == correctAnswer) {
      newScore++;
    }

    if (state.currentQuestionIndex < state.questions.length - 1) {
      emit(state.copyWith(
        score: newScore,
        currentQuestionIndex: state.currentQuestionIndex + 1,
      ));
    } else {
      emit(state.copyWith(
        score: newScore,
        isQuizFinished: true,
      ));
    }
  }

  void _onResetQuiz(ResetQuiz event, Emitter<QuizState> emit) {
    emit(QuizState.initial());
  }
}
