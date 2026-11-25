import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/saved_jobs_model.dart';
import '../models/vacancy_model.dart';
import '../widgets/error_view.dart';
import '../widgets/vacancy_card.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // watch в build: экран следит за моделью вакансий
    final model = context.watch<VacancyModel>();

    // выбираем, что показать в области списка — одно из ТРЁХ состояний
    final Widget listArea;
    if (model.isLoading) {
      // 1) грузится — крутится кружок
      listArea = const Center(child: CircularProgressIndicator());
    } else if (model.error != null) {
      // 2) ошибка — текст + кнопка Retry (read: это действие)
      listArea = ErrorView(
        message: model.error!,
        onRetry: () => context.read<VacancyModel>().load(),
      );
    } else {
      // 3) данные — список вакансий из МОДЕЛИ (не из mock_data!)
      listArea = ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: model.vacancies.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final vacancy = model.vacancies[index];

          return VacancyCard(
            vacancy: vacancy,
            onTap: () {
              context.push('/jobs/${vacancy.id}');
            },
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs'),
        actions: [
          // Consumer: перерисовывается ТОЛЬКО этот значок, а не весь экран
          Consumer<SavedJobsModel>(
            builder: (context, saved, child) => IconButton(
              onPressed: () => context.push('/jobs/saved'),
              icon: Badge(
                isLabelVisible: saved.count > 0,
                label: Text('${saved.count}'),
                child: child!,
              ),
            ),
            child: const Icon(Icons.bookmark_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search jobs',
                hintText: 'For example, Python Developer',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                ChoiceChip( //выбор фильтра
                  label: const Text('All'),
                  selected: true,
                  onSelected: (_) {},
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Chișinău'),
                  selected: false,
                  onSelected: (_) {},
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Remote'),
                  selected: true,
                  onSelected: (_) {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // сюда подставляется одно из трёх: кружок / ошибка / список
          Expanded(child: listArea),
        ],
      ),
    );
  }
}