import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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

  String? _selectedVacancy;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _coverLetterController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Application sent'),
      ),
    );

    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        context.pop();
      }
    });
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

            DropdownButtonFormField<String>(
              value: _selectedVacancy,
              decoration: const InputDecoration(
                labelText: 'Select a vacancy',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'python',
                  child: Text('Junior Python Developer'),
                ),
                DropdownMenuItem(
                  value: 'data',
                  child: Text('Data Analyst'),
                ),
                DropdownMenuItem(
                  value: 'business',
                  child: Text('Business Analyst'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedVacancy = value;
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
              onPressed: _save,
              child: const Text('Send application'),
            ),
          ],
        ),
      ),
    );
  }
}