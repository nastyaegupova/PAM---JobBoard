import 'package:flutter/material.dart';
import 'applications_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    //Возьми цвета, которые настроены для нашего приложения, и сохрани их в переменную colors

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой профиль'),
      ),
      body: ListView( //озволяет прокручивать содержимое,
        // если его становится больше, чем помещается на экране.
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar( //создаёт круглый аватар.
            radius: 48,
            backgroundColor: colors.primaryContainer, //цвет для контейнера/фона
            child: Icon(
              Icons.person,
              size: 52,
              color: colors.onPrimaryContainer,//цвет текста/иконки НА primaryContainer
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

          Card(
            child: ListTile(
              leading: Icon(
                Icons.school,
                color: colors.primary,
              ),
              title: const Text('Образование'),
              subtitle: const Text('4 курс, программная инженерия'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(
                Icons.location_on,
                color: colors.primary,
              ),
              title: const Text('Город'),
              subtitle: const Text('Кишинёв'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(
                Icons.work,
                color: colors.primary,
              ),
              title: const Text('Желаемая должность'),
              subtitle: const Text('Junior Flutter Developer'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.description),
              title: const Text('My applications'),
              subtitle: const Text('View your submitted applications'),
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