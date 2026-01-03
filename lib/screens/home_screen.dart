import 'package:first_flutter_app/providers/task_provider.dart';
import 'package:first_flutter_app/widgets/task_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = Provider.of<TaskProvider>(context).tasks;
    return Scaffold(
      appBar: AppBar(

        title: Text('Text TODO List'),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (cts, index) {
          final task = tasks[index];
          return TaskTile(
            title: task.title,
            isDone: task.isDone,
            onChanged: (newValue) {},
            onTap: () {
              Navigator.of(context).pushNamed('/task-detail', arguments: task.id);
            },
          );
        }),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 16.0, right: 16.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Secondary button placed to the left of the primary Add button
              FloatingActionButton(
                heroTag: 'secondary',
                onPressed: () {
                  // TODO: replace with the desired action

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Secondary action')),
                  );
                  Navigator.of( context).pushNamed('/task-detail', arguments: 'sample-task-id');
                },
                mini: true,
                child: const Icon(Icons.info_outline),
              ),
              const SizedBox(width: 12.0),
              // Primary Add button
              FloatingActionButton(
                heroTag: 'add',
                onPressed: () {
                  Navigator.of(context).pushNamed('/add-task');
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        
    );
  }
}

  