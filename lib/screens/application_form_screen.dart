import 'package:flutter/material.dart';

class ApplicationFormScreen extends StatelessWidget {
  const ApplicationFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply for a job'),
      ),
      body: ListView(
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

          const TextField(
            decoration: InputDecoration(
              labelText: 'Full name',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          const TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          DropdownMenu<String>(
            label: const Text('Select a vacancy'),
            expandedInsets: EdgeInsets.zero,
            dropdownMenuEntries: const [
              DropdownMenuEntry(
                value: 'python',
                label: 'Junior Python Developer',
              ),
              DropdownMenuEntry(
                value: 'data',
                label: 'Data Analyst',
              ),
              DropdownMenuEntry(
                value: 'business',
                label: 'Business Analyst',
              ),
            ],
          ),

          const SizedBox(height: 16),

          const TextField(
            maxLines: 5,
            decoration: InputDecoration(
              labelText: 'Cover letter',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 24),

          FilledButton(
            onPressed: () {},
            child: const Text('Send application'),
          ),
        ],
      ),
    );
  }
}