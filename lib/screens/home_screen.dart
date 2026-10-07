import 'package:flutter/material.dart';
import 'jobs_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JobBoard'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Welcome to JobBoard!',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'What would you like to do?',
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 24),

          Card(
              elevation: 10,
            child: ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Browse jobs'),
              subtitle: const Text('Find your next job opportunity'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const JobsScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          Card(
            elevation: 10,
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text('My profile'),
              subtitle: const Text('View your personal information'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}