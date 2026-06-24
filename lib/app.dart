import 'package:flutter/material.dart';
import 'features/home/presentation/home_screen.dart';

class SproutAssignmentApp extends StatelessWidget {
  const SproutAssignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sprout Assignment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8E7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB84D),
          brightness: Brightness.light,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
