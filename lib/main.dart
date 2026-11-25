import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/mock_vacancy_repository.dart';
import 'models/saved_jobs_model.dart';
import 'models/vacancy_model.dart';
import 'router.dart';

void main() {
  // 1) создаём фейковый сервер (на L5 тут будет настоящий)
  final repository = MockVacancyRepository();

  runApp(
    // несколько моделей наверху — MultiProvider
    MultiProvider(
      providers: [
        // сам сервер — для переключателя «сломать сеть» в профиле (Задание 7)
        Provider<MockVacancyRepository>.value(value: repository),

        // 2) + 3) модель вакансий: получает сервер и сразу загружает
        ChangeNotifierProvider(
          create: (_) => VacancyModel(repository)..load(),
        ),

        // модель сохранённых (из Задания 2)
        ChangeNotifierProvider(create: (_) => SavedJobsModel()),
      ],
      child: const JobBoardApp(),
    ),
  );
}

class JobBoardApp extends StatelessWidget {
  const JobBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'JobBoard',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      routerConfig: router,
    );
  }
}