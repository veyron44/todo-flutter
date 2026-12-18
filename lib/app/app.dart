import 'package:flutter/material.dart';
import 'package:todo/features/todos/presentation/screen/todoscreen.dart';
import 'package:todo/core/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme,
      home: TodoScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
