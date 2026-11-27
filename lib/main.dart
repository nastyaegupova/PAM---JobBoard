import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/mock_application_repository.dart';
import 'data/mock_vacancy_repository.dart';
import 'models/applications_model.dart';
import 'models/saved_jobs_model.dart';
import 'models/vacancy_model.dart';
import 'router.dart';

void main() {
  // ЗДЕСЬ (и только здесь) выбираем источники данных.
  // На L5 тут будут настоящие серверы — и больше ничего не меняется.
  final vacancyRepository = MockVacancyRepository();
  final applicationRepository = MockApplicationRepository();

  runApp(
    MultiProvider(
      providers: [
        // фейковые серверы — для переключателя «сломать сеть» в профиле (Задание 7)
        Provider<MockVacancyRepository>.value(value: vacancyRepository),
        Provider<MockApplicationRepository>.value(value: applicationRepository),

        // модель вакансий: получает сервер вакансий и сразу грузит
        ChangeNotifierProvider(
          create: (_) => VacancyModel(vacancyRepository)..load(),
        ),

        // модель откликов: получает сервер откликов и сразу грузит
        ChangeNotifierProvider(
          create: (_) => ApplicationsModel(applicationRepository)..load(),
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