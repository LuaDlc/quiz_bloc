part of 'quiz_bloc.dart';

sealed class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizLoaded extends QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int correctAnswers;
  final bool isFinished;
  final int score;

  const QuizLoaded({
    required this.questions,
    required this.currentQuestionIndex,
    required this.correctAnswers,
    this.isFinished = false,
    required this.score,
  });

  Question get currentQuestion => questions[currentQuestionIndex];

  QuizLoaded copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    int? correctAnswers,
    bool? isFinished,
    int? score,
  }) {
    return QuizLoaded(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      isFinished: isFinished ?? this.isFinished,
      score: score ?? this.score,
    );
  }

  @override
  List<Object> get props => [
    questions,
    currentQuestionIndex,
    correctAnswers,
    isFinished,
    score,
  ];
}

class QuizError extends QuizState {
  final String message;

  const QuizError(this.message);

  @override
  List<Object> get props => [message];
}
