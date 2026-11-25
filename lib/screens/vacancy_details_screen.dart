import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/vacancy_model.dart';
import '../widgets/info_row.dart';
import 'package:provider/provider.dart';
import '../models/saved_jobs_model.dart';
class VacancyDetailsScreen extends StatelessWidget {
  final int id;

  const VacancyDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    // watch в build: берём модель вакансий и следим за ней
    final model = context.watch<VacancyModel>();

    // ищем вакансию в МОДЕЛИ (а не в mock_data)
    final vacancy = model.byId(id);

    // вакансии нет — у этого два смысла:
    if (vacancy == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Vacancy details')),
        body: Center(
          child: model.isLoading
              ? const CircularProgressIndicator()       // список ещё грузится
              : const Text('Vacancy does not exist'),   // загружен, а такой нет
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vacancy details'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(
            Icons.work,
            size: 80,
          ),

          const SizedBox(height: 20),

          Text(
            vacancy.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            vacancy.company,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 24),

          Card(
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.location_on,
                  label: 'Location',
                  value: vacancy.location,
                ),
                InfoRow(
                  icon: Icons.payments,
                  label: 'Salary',
                  value: '${vacancy.salary.toStringAsFixed(0)} MDL',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'About the vacancy',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'This vacancy is suitable for a motivated specialist '
                'who wants to develop professional skills.',
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 24),

          FilledButton(
            onPressed: () {
              context.push('/jobs/apply');
            },
            child: const Text('Apply for this job'),
          ),

          const SizedBox(height: 12),

          OutlinedButton(
            onPressed: () {
              context.read<SavedJobsModel>().add(vacancy);
            },
            child: const Text('Save job'),
          ),
        ],
      ),
    );
  }
}
