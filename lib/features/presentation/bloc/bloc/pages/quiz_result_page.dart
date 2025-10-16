// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/quiz_bloc.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int total;
  const ResultPage({super.key, required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    final int wrongAsners = total - score;
    final bool passed = score >= (total / 2);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
        automaticallyImplyActions: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Lottie.asset(
                passed
                    ? 'assets/animations/winner.json'
                    : 'assets/animations/bearfail.json',
                width: 180,
                repeat: false,
              ),
              SizedBox(height: 30),
              Text(passed ? 'Parabens' : 'Não foi dessa vez'),
              Text('voce acertou $score de $total perguntas'),
              SizedBox(height: 6),
              Text('Errou $wrongAsners perguntas'),
              SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<QuizBloc>().add(RestartQuizEvent());
                },
                icon: const Icon(Icons.restart_alt),
                label: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
