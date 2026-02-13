import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/cycle_repository.dart';
import 'logic/bloc/home/home_bloc.dart';
import 'logic/bloc/home/home_event.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cycle Tracker',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF131415),
        primaryColor: const Color(0xFF4CAF50),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF4CAF50),
          secondary: Color(0xFF2E7D32),
        ),
      ),
      home: RepositoryProvider(
        create: (context) => CycleRepository(),
        child: BlocProvider(
          create: (context) => HomeBloc(
            repository: RepositoryProvider.of<CycleRepository>(context),
          )..add(LoadHomeData()),
          child: const HomeScreen(),
        ),
      ),
    );
  }
}
