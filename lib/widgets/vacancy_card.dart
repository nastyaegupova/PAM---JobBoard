import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class VacancyCard extends StatelessWidget { // передает их сбда
  final Vacancy vacancy;
  final VoidCallback? onTap;

  const VacancyCard({ // принимает из job_screen параметры
    super.key,
    required this.vacancy,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.work),
        ),
        title: Text(vacancy.title),
        subtitle: Text(
          '${vacancy.company}\n'
              '${vacancy.location}\n'
              '${vacancy.salary.toStringAsFixed(0)} MDL',
        ),
        isThreeLine: true,
        onTap: onTap,
      ),
    );
  }
}