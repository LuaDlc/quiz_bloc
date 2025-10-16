import 'package:quiz_bloc/data/models/question.dart';
import 'package:quiz_bloc/data/services/quiz_service.dart';

class QuizRepository {
  final QuizService _service;

  QuizRepository(this._service);

  Future<List<Question>> fetchQuestions() async {
    try {
      final questions = await _service.fetchQuestions();
      return questions;
    } catch (e) {
      throw Exception('erro ao buscar perguntas: $e');
    }
  }
}
