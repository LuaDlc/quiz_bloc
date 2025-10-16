import 'package:flutter/material.dart';
import 'package:quiz_bloc/data/repositories/quiz_repository.dart';
import 'package:quiz_bloc/data/services/quiz_service.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/pages/quiz_result_page.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/pages/quiz_view.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/quiz_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          QuizBloc(QuizRepository(QuizService()))..add(LoadQuizEvent()),
      child: const _QuizPageContent(),
    );
  }
}

class _QuizPageContent extends StatelessWidget {
  const _QuizPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz de Programação')),
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state is QuizLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QuizError) {
            return Center(child: Text(state.message));
          }

          if (state is QuizLoaded) {
            if (state.isFinished) {
              return ResultPage(
                score: state.score,
                total: state.questions.length,
              );
            }
            return QuizView(questions: state.questions);
          }
          return const Center(child: Text('Carregando quiz...'));
        },
      ),
    );
  }
}
