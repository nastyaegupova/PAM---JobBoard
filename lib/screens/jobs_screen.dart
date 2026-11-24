import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/mock_data.dart';
import '../widgets/vacancy_card.dart';
import 'package:provider/provider.dart';
import '../models/saved_jobs_model.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Jobs'),
          actions: [
            // Consumer: перерисовывается ТОЛЬКО этот значок, а не весь экран
            Consumer<SavedJobsModel>(
              builder: (context, our_model, child) => IconButton(
                onPressed: () => context.push('/jobs/saved'),
                icon: Badge(
                  isLabelVisible: our_model.count > 0,
                  label: Text('${our_model.count}'),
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

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: mockVacancies.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) { //функция, которая описывает, как должна выглядеть одна карточка списка.
                final vacancy = mockVacancies[index];

                return VacancyCard(
                  vacancy: vacancy,
                  onTap: () {
                    context.push('/jobs/${vacancy.id}');
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
