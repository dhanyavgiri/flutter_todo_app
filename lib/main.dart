import 'package:first_flutter_app/providers/task_provider.dart';
import 'package:first_flutter_app/screens/add_task_screen.dart';
import 'package:first_flutter_app/screens/home_screen.dart';
import 'package:first_flutter_app/screens/task_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context) => TaskProvider(),
      child: MaterialApp(
        title: 'Flutter TODO App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/add-task': (context) => AddTaskScreen(),
          '/task-detail': (context) {
            final args = ModalRoute.of(context)?.settings.arguments;
            final taskId = args is String ? args : '';
            return TaskDetailScreen(taskId: taskId);
          },
        },
      ),
    );
  }
}
