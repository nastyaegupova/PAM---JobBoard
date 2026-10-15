import 'package:flutter/material.dart';
import 'applications_screen.dart';
import '../widgets/info_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой профиль'),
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
              'Анастасия Егупова',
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

          InfoRow(
            icon: Icons.school,
            label: 'Образование',
            value: '4 курс, программная инженерия',
          ),

          InfoRow(
            icon: Icons.location_on,
            label: 'Город',
            value: 'Кишинёв',
          ),

          InfoRow(
            icon: Icons.work,
            label: 'Желаемая должность',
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ApplicationsScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit),
            label: const Text('Редактировать профиль'),
          ),
        ],
      ),
    );
  }
}