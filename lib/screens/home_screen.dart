import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo.dart';
import '../theme/app_theme.dart';
import '../widgets/add_todo_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Girly Tasks ✿')),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Todo>('todos').listenable(),
        builder: (context, Box<Todo> box, _) {
          if (box.values.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_awesome, size: 64, color: AppTheme.pinkMain),
                  const SizedBox(height: 16),
                  Text(
                    'No tasks yet! Add one ✨',
                    style: TextStyle(color: AppTheme.pinkAccent, fontSize: 18),
                  ),
                ],
              ),
            );
          }

          final todos = box.values.toList().cast<Todo>();
          todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      activeColor: AppTheme.pinkAccent,
                      onChanged: (value) {
                        todo.isCompleted = value ?? false;
                        todo.save();
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: todo.isCompleted
                            ? Colors.grey
                            : AppTheme.textDark,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: AppTheme.pinkMain,
                      ),
                      onPressed: () => todo.delete(),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const AddTodoSheet(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
