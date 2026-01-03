import 'package:first_flutter_app/models/task.dart';
import 'package:first_flutter_app/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTaskScreen extends StatelessWidget {

  
  final TextEditingController _taskController = TextEditingController();

  AddTaskScreen({super.key});

  void addTask(BuildContext context) {
    final text = _taskController.text;
    if (text.isNotEmpty) {
      Provider.of<TaskProvider>(context, listen: false)
          .addTask(Task(id: UniqueKey().toString(), title: text, isDone: false));
          Navigator.of(context).pop();
    }
    // Logic to add task will go here
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Task'),
      ),
      body: Padding( 
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          TextField(
            controller: _taskController,
            decoration: InputDecoration(labelText: 'Task Title'),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => addTask(context),
            child: Text('Add Task'),
          ),
        ]
       )
      )
    );
  }
}