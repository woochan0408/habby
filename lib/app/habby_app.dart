import 'package:flutter/material.dart';

import '../features/home/presentation/home_screen.dart';
import '../shared/theme/habby_theme.dart';

class HabbyApp extends StatelessWidget {
  const HabbyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habby',
      theme: HabbyTheme.light(),
      home: const HomeScreen(),
    );
  }
}
