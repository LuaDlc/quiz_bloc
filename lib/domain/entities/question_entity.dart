import 'package:equatable/equatable.dart';

class QuestionEntity extends Equatable {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;

  const QuestionEntity({
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });
  @override
  List<Object?> get props => [text, options, correctAnswerIndex];
}
