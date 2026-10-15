import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/profile_screen.dart';

//Scaffold — это каркас одного экрана,
// MaterialApp — основа всего приложения.
void main() {
  runApp(const JobBoardApp());
}

class JobBoardApp extends StatelessWidget {
  const JobBoardApp({super.key}); //Вот как создать объект этого класса

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobBoard',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const AuthScreen(),


    );
  }
}