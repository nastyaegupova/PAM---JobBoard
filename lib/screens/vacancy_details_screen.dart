import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'application_form_screen.dart';
import '../widgets/info_row.dart';

class VacancyDetailsScreen extends StatelessWidget {
  final Vacancy vacancy;

  const VacancyDetailsScreen({
    super.key,
    required this.vacancy,
  });

  @override
  Widget build(BuildContext context) {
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
              ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Location'),
                subtitle: Text(vacancy.location),
              ),
              ListTile(
                leading: const Icon(Icons.payments),
                title: const Text('Salary'),
                subtitle: Text(
                  '${vacancy.salary.toStringAsFixed(0)} MDL',
                ),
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
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ApplicationFormScreen(),
            ),
          );
        },
        child: const Text('Apply for this job'),
      ),
        ],
      ),
    );
  }
}