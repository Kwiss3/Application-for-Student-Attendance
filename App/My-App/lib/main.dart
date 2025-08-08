import 'package:flutter/material.dart';
import 'pages/signup_page.dart';
import 'pages/teacher_qr_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF9EC1FF);

    final baseScheme = ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Register UI',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: baseScheme.copyWith(primary: primaryBlue),
        scaffoldBackgroundColor: Colors.white,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF88A8E8), width: 1.4),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF88A8E8), width: 1.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF648CE0), width: 2),
          ),
        ),
      ),
      home: const SignUpPage(),
      routes: {
        '/signup': (_) => const SignUpPage(),
        '/teacher-qr': (_) => const TeacherQrPage(),
      },
    );
  }
}
