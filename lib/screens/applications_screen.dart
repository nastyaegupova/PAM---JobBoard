import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/application.dart';
import '../models/applications_model.dart';
import '../widgets/error_view.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  // Удаление: диалог «точно?» → удалить через модель → ок или ошибка.
  // Возвращает true — карточку убрать, false — вернуть на место.
  Future<bool> _confirmAndDelete(
      BuildContext context, Application application) async {
    // 1) спрашиваем пользователя
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Withdraw application?'),
        content: Text(
            'Your application for "${application.vacancy}" will be deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return false; // передумал

    // 2) удаляем через модель (read — это действие)
    final error =
    await context.read<ApplicationsModel>().remove(application.id);
    if (!context.mounted) return false; // экран могли закрыть, пока ждали

    // 3) ошибка — показываем и возвращаем карточку на место
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return false;
    }
    return true; // удалено
  }

  @override
  Widget build(BuildContext context) {
    // watch в build: экран следит за моделью откликов
    final model = context.watch<ApplicationsModel>();

    // одно из ТРЁХ состояний
    final Widget body;
    if (model.isLoading) {
      // 1) грузится
      body = const Center(child: CircularProgressIndicator());
    } else if (model.error != null) {
      // 2) ошибка + Retry
      body = ErrorView(
        message: model.error!,
        onRetry: () => context.read<ApplicationsModel>().load(),
      );
    } else if (model.applications.isEmpty) {
      // данные есть, но список пуст
      body = const Center(child: Text('No applications yet'));
    } else {
      // 3) данные — список откликов из МОДЕЛИ
      body = ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: model.applications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final application = model.applications[index];

          return Dismissible(
            key: ValueKey(application.id), // ключ из данных
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              color: Colors.red,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            // перед удалением — диалог и запрос к серверу
            confirmDismiss: (_) => _confirmAndDelete(context, application),
            child: Card(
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
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My applications'),
      ),
      body: body,
    );
  }
}