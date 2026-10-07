import 'package:flutter/material.dart';

class Application {
  final String vacancy;
  final String company;
  final String date;
  final String status;

  const Application(
      this.vacancy,
      this.company,
      this.date,
      this.status,
      );
}

const mockApplications = [
  Application(
    'Junior Python Developer',
    'Orange',
    '01 October 2026',
    'Under review',
  ),
  Application(
    'Data Analyst',
    'MAIB',
    '28 September 2026',
    'Sent',
  ),
  Application(
    'Business Analyst',
    'Moldcell',
    '25 September 2026',
    'Interview',
  ),
  Application(
    'Project Manager',
    'Endava',
    '20 September 2026',
    'Under review',
  ),
  Application(
    'UI/UX Designer',
    'Amdaris',
    '18 September 2026',
    'Rejected',
  ),
  Application(
    'QA Engineer',
    'Allied Testing',
    '15 September 2026',
    'Sent',
  ),
];

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My applications'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: mockApplications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final application = mockApplications[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.description),
              ),
              title: Text(
                application.vacancy,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${application.company}\n'
                    '${application.date}\n'
                    'Status: ${application.status}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}