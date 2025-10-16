import 'package:dio/dio.dart';
import 'package:quiz_bloc/data/models/question.dart';

class QuizService {
  final Dio _dio = Dio();

  Future<List<Question>> fetchQuestions() async {
    final response = await _dio.get(
      'https://opentdb.com/api.php?amount=10&category=18&difficulty=medium&type=multiple',
      queryParameters: {
        'amount': '20',
        'category': 18,
        'difficulty': 'medium',
        'type': 'multiple',
      },
    );

    if (response.statusCode == 200 && response.data['response_code'] == 0) {
      final List results = response.data['results'];
      return results.map((item) => Question.fromApi(item)).toList();
    } else {
      throw Exception('Erro ao buscar perguntas');
    }
  }
}
