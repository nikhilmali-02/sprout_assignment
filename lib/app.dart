import 'package:flutter/material.dart';
import 'features/home/presentation/home_screen.dart';

class PlayLabApp extends StatelessWidget {
  const PlayLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Play Lab',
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
