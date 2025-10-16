class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });

  factory Question.fromApi(Map<String, dynamic> json) {
    final correctAnswer = json['correct_answer'];
    final incorrectAnswers = List<String>.from(json['incorrect_answers']);
    final allOptions = [...incorrectAnswers, correctAnswer]..shuffle();
    final List<String> stringOptions = allOptions.cast<String>();

    return Question(
      text: json['question'],
      options: stringOptions,
      correctAnswerIndex: stringOptions.indexOf(correctAnswer),
    );
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text'],
      options: json['options'],
      correctAnswerIndex: json['correctAnswerIndex'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'options': options,
      'correctAnserIndex': correctAnswerIndex,
    };
  }
}
