import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/saved_jobs_model.dart';
import 'router.dart';

void main() {
  runApp(
    // Модель создаётся над всем приложением — её видят все экраны.
    // create: фабрика (а не готовый объект) — Provider сам создаст и сам удалит.
    ChangeNotifierProvider(
      create: (_) => SavedJobsModel(),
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
      routerConfig: router, //передали объект router из router.dart
    );
  }
}