import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/quiz_provider.dart';
import 'screens/quiz_page.dart';

void main() {
  runApp(const MyApp());
}

/// Main application widget that sets up the Provider and MaterialApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuizProvider(),
      child: MaterialApp(
        title: 'Quiz App',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          useMaterial3: true,
          fontFamily: 'Inter',
          scaffoldBackgroundColor: const Color(0xFF0F0F23),
        ),
        home: const QuizPage(title: 'T/F Challenge'),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}