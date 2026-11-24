import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/saved_jobs_model.dart';
import '../widgets/vacancy_card.dart';


class SavedJobsScreen extends StatelessWidget {
  const SavedJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    //Достаём модель и кладём её в переменную saved.
    // watch значит «следи за моделью». Как только в модели вызовется
    // notifyListeners(), build вызовется заново, и экран перерисуется.
    final saved = context.watch<SavedJobsModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Saved jobs (${saved.count})'),
      ),
      body: saved.items.isEmpty
          ? const Center(child: Text('No saved jobs yet'))
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: saved.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) { // берем вакансию под индексом
          final vacancy = saved.items[index];

          // Карточка, которую можно смахнуть
          return Dismissible(
            key: ValueKey(vacancy.id), // по Id Так Flutter понимает, какую именно карточку смахнули.
            direction: DismissDirection.endToStart, // смахивать влево
            background: Container( // красный фон при свайпе
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              color: Colors.red,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            // когда пользователь смахиваает - вызывает Read - он достает модель и мы удаляем из нее вакансию
            onDismissed: (_) =>
                context.read<SavedJobsModel>().remove(vacancy.id),
            child: VacancyCard(
              vacancy: vacancy,
              onTap: () => context.push('/jobs/${vacancy.id}'),
            ),
          );
        },
      ),
    );
  }
}