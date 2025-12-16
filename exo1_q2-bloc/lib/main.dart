import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/quiz_bloc.dart';
import 'screens/quiz_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizBloc(),
      child: MaterialApp(
        title: 'Quiz BLoC',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const QuizPage(title: 'Questions/Réponses (BLoC)'),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
