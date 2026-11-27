import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/application.dart';
import '../models/applications_model.dart';
import '../models/vacancy_model.dart';

class ApplicationFormScreen extends StatefulWidget {
  const ApplicationFormScreen({super.key});

  @override
  State<ApplicationFormScreen> createState() {
    return _ApplicationFormScreenState();
  }
}

class _ApplicationFormScreenState
    extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _coverLetterController = TextEditingController();

  int? _selectedVacancyId; // номер выбранной вакансии (раньше был текст)
  bool _sending = false;    // идёт отправка? (эфемерное состояние → setState)

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _coverLetterController.dispose();
    super.dispose();
  }

  // сегодняшняя дата в виде «27 November 2026»
  String _today() {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June', 'July',
      'August', 'September', 'October', 'November', 'December',
    ];
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')} ${months[now.month - 1]} ${now.year}';
  }

  // валидный submit ПИШЕТ отклик через модель → repository
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return; // валидация из L3 — без изменений

    // находим выбранную вакансию в модели вакансий
    final vacancy = context.read<VacancyModel>().byId(_selectedVacancyId!)!;

    // собираем отклик из формы; id = 0 — настоящий номер даст сервер
    final draft = Application(
      0,
      vacancy.title,
      vacancy.company,
      _today(),
      'Sent',
    );

    setState(() => _sending = true);
    // отпарвляем вакансию
    final error = await context.read<ApplicationsModel>().add(draft);
    if (!mounted) return; // экран могли закрыть, пока ждали ответ
    setState(() => _sending = false);

    if (error != null) {
      // ошибка — показываем, данные остаются в полях
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Application sent')),
    );
    context.pop(); // список откликов УЖЕ обновился — notifyListeners
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply for a job'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Application form',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Full name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Name is required';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email is required';
                }

                if (!value.contains('@')) {
                  return 'Enter a valid email';
                }

                return null;
              },
            ),

            const SizedBox(height: 16),

            // вакансии для выбора берём из МОДЕЛИ, а не пишем руками
            DropdownButtonFormField<int>(
              value: _selectedVacancyId,
              decoration: const InputDecoration(
                labelText: 'Select a vacancy',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final v in context.watch<VacancyModel>().vacancies)
                  DropdownMenuItem(
                    value: v.id,
                    child: Text('${v.title} — ${v.company}'),
                  ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedVacancyId = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Select a vacancy';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _coverLetterController,
              maxLines: 5,
              textInputAction: TextInputAction.newline,
              decoration: const InputDecoration(
                labelText: 'Cover letter',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Cover letter is required';
                }

                if (value.trim().length < 20) {
                  return 'Cover letter is too short';
                }

                return null;
              },
            ),

            const SizedBox(height: 24),

            FilledButton(
              onPressed: _sending ? null : _save, // пока отправляем — кнопка неактивна
              child: _sending
                  ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text('Send application'),
            ),
          ],
        ),
      ),
    );
  }
}