import 'package:flutter/material.dart';

// Экран ошибки: текст + кнопка «Retry». Пишем один раз, используем везде.
class ErrorView extends StatelessWidget {
  final String message;        // текст ошибки
  final VoidCallback onRetry;  // что делать по кнопке «Retry»

  const ErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}