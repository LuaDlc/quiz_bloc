import 'package:flutter/material.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/pages/quiz_page.dart';
import 'package:quiz_bloc/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); //
  await di.init();
  // final quizService = QuizService();
  // final quizRepository = QuizRepository(quizService);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const QuizPage(),
    );
  }
}
