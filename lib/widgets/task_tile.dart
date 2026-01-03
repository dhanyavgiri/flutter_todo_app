import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final String title;
  final bool isDone;
  final Function(bool?) onChanged;
  final VoidCallback? onTap;

  const TaskTile({
    Key? key,
    required this.title,
    required this.isDone,
    required this.onChanged,
    this.onTap,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: Checkbox(
        value: isDone,
        onChanged: onChanged,
      ),
      onTap: onTap,
    );
  }
}
