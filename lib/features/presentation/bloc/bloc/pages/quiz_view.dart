import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_bloc/data/models/question.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/quiz_bloc.dart';

class QuizView extends StatefulWidget {
  final List<Question> questions;
  const QuizView({super.key, required this.questions});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizBloc, QuizState>(
      builder: (context, state) {
        if (state is QuizLoaded) {
          final currentQuestionIndex = state.currentQuestionIndex;
          final question = state.questions[currentQuestionIndex];
          return Padding(
            padding: const EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pergunta ${state.currentQuestionIndex + 1}/${state.questions.length}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                Text(
                  question.text,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 20),

                RadioGroup<int>(
                  groupValue: selectedIndex,
                  onChanged: (int? value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                  child: Column(
                    children: [
                      for (
                        int index = 0;
                        index < question.options.length;
                        index++
                      )
                        RadioMenuButton<int>(
                          value: index,
                          groupValue: selectedIndex,
                          onChanged: (int? value) {
                            context.read<QuizBloc>().add(
                              AnswerQuestionsEvent(index),
                            );
                          },
                          child: Text(question.options[index]),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: selectedIndex == null
                      ? null
                      : () {
                          setState(() {
                            selectedIndex = null;
                          });
                          context.read<QuizBloc>().add(NextQuestionEvent());
                        },
                  child: Text(
                    state.currentQuestionIndex == state.questions.length - 1
                        ? 'Finalizar'
                        : 'Proxima',
                  ),
                ),
              ],
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
