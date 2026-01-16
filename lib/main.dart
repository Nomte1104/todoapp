import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/todo.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register Adapter (Manual/Generated)
  // If the generation failed, we might need to manually register if we can't fix it.
  // For now, assuming generation will work or we'll fix it.
  Hive.registerAdapter(TodoAdapter());

  // Open the box
  await Hive.openBox<Todo>('todos');

  runApp(const GirlieTodoApp());
}

class GirlieTodoApp extends StatelessWidget {
  const GirlieTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Girly Todo App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
