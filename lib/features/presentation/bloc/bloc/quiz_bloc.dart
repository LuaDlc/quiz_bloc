import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quiz_bloc/data/models/question.dart';
import 'package:quiz_bloc/data/repositories/quiz_repository.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository quizRepository;

  QuizBloc(this.quizRepository) : super(QuizInitial()) {
    on<LoadQuizEvent>(_onLoadQuizEvent);
    on<AnswerQuestionsEvent>(_onAnswerQuestionEvent);
    on<NextQuestionEvent>(_onNextQuestionEvent);
    on<FinishedQuizEvent>(_onFinishedQuizEvent);
    on<RestartQuizEvent>(_onRestartQuestionEvent);
  }

  Future<void> _onLoadQuizEvent(
    LoadQuizEvent event,
    Emitter<QuizState> emit,
  ) async {
    emit(QuizLoading());
    try {
      final questions = await quizRepository.fetchQuestions();
      emit(
        QuizLoaded(
          questions: questions,
          currentQuestionIndex: 0,
          correctAnswers: 0,
          isFinished: false,
          score: 0,
        ),
      );
    } catch (e) {
      emit(QuizError('Erro ao carregar perguntas $e'));
    }
  }

  void _onAnswerQuestionEvent(
    AnswerQuestionsEvent event,
    Emitter<QuizState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizLoaded) {
      final currentQuestion = currentState.currentQuestion;
      final isCorrect =
          event.selectedIndex == currentQuestion.correctAnswerIndex;

      final updatedCorrectAnswers = isCorrect
          ? currentState.correctAnswers + 1
          : currentState.correctAnswers;

      final updatedScore = isCorrect
          ? currentState.score + 1
          : currentState.score;

      final nextIndex = currentState.currentQuestionIndex + 1;
      final isFinished = nextIndex >= currentState.questions.length;

      emit(
        currentState.copyWith(
          currentQuestionIndex: isFinished
              ? currentState.currentQuestionIndex
              : nextIndex,
          correctAnswers: updatedCorrectAnswers,
          score: updatedScore,
          isFinished: isFinished,
        ),
      );
    }
  }

  void _onNextQuestionEvent(
    NextQuestionEvent event,
    Emitter<QuizState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizLoaded) {
      final nextIndex = currentState.currentQuestionIndex + 1;

      if (nextIndex < currentState.questions.length) {
        emit(currentState.copyWith(currentQuestionIndex: nextIndex));
      } else {
        emit(currentState.copyWith(isFinished: true));
      }
    }
  }

  void _onRestartQuestionEvent(
    RestartQuizEvent event,
    Emitter<QuizState> emit,
  ) async {
    emit(QuizInitial());
    add(LoadQuizEvent());
  }

  void _onFinishedQuizEvent(FinishedQuizEvent event, Emitter<QuizState> emit) {
    final state = this.state;
    if (state is QuizLoaded) {
      emit(state.copyWith(isFinished: true));
    }
  }
}
