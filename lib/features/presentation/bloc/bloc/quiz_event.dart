part of 'quiz_bloc.dart';

sealed class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object> get props => [];
}

class LoadQuizEvent extends QuizEvent {}

class AnswerQuestionsEvent extends QuizEvent {
  final int selectedIndex;

  const AnswerQuestionsEvent(this.selectedIndex);

  @override
  List<Object> get props => [selectedIndex];
}

class NextQuestionEvent extends QuizEvent {}

class FinishedQuizEvent extends QuizEvent {}

class RestartQuizEvent extends QuizEvent {}
