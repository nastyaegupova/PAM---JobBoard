import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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