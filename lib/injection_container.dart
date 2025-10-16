import 'package:get_it/get_it.dart';
import 'package:quiz_bloc/data/repositories/quiz_repository.dart';
import 'package:quiz_bloc/features/presentation/bloc/bloc/quiz_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => QuizBloc(sl()));

  sl.registerLazySingleton<QuizRepository>(() => QuizRepository(sl()));
}
