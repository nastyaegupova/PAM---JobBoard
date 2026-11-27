import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/mock_application_repository.dart';
import '../data/mock_vacancy_repository.dart';
import '../widgets/info_row.dart';

Future<void> _logout(BuildContext context) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Log out?'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Yes, log out'),
          ),
        ],
      );
    },
  );

  if (answer == true && context.mounted) {
    context.go('/login');
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // положение переключателя — нужно только этому экрану → setState
  bool _simulateError = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.person,
              size: 52,
              color: colors.onPrimaryContainer,
            ),
          ),

          const SizedBox(height: 16),

          const Center(
            child: Text(
              'Anastasia Egupova',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Center(
            child: Text('anastasia.egupova@gmail.com'),
          ),

          const SizedBox(height: 32),

          const InfoRow(
            icon: Icons.school,
            label: 'Education',
            value: '4th year, Software Engineering',
          ),

          const InfoRow(
            icon: Icons.location_on,
            label: 'City',
            value: 'Chisinau',
          ),

          const InfoRow(
            icon: Icons.work,
            label: 'Desired position',
            value: 'Junior Flutter Developer',
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.description),
              title: const Text('My applications'),
              subtitle: const Text(
                'View your submitted applications',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.go('/applications');
              },
            ),
          ),

          const SizedBox(height: 16),

          // Леса для демонстрации: единственное место UI, которое знает о mock.
          // Исчезнет на L5 вместе с mock-серверами.
          SwitchListTile(
            title: const Text('Simulate network error'),
            subtitle: const Text('Every request will fail'),
            secondary: const Icon(Icons.wifi_off),
            value: _simulateError,
            onChanged: (value) {
              setState(() => _simulateError = value); // переключатель на экране
              // «ломаем» оба фейковых сервера (read — это действие)
              context.read<MockVacancyRepository>().simulateError = value;
              context.read<MockApplicationRepository>().simulateError = value;
            },
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            label: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}