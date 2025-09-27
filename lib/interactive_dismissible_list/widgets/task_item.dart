import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onDelete;
  final VoidCallback onToggleCompleted;

  const TaskItem({
    super.key,
    required this.task,
    required this.index,
    required this.onDelete,
    required this.onToggleCompleted,
  });

  Future<bool?> _showDeleteConfirmationDialog(
    BuildContext context,
    String taskText,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Task'),
          content: Text('Are you sure you want to delete "$taskText"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableDragStartListener(
      key: ValueKey(task.id),
      index: index,
      child: Dismissible(
        key: Key(task.id),
        direction: DismissDirection.horizontal,
        background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white, size: 24),
        ),
        confirmDismiss: (direction) async {
          return await _showDeleteConfirmationDialog(context, task.text);
        },
        onDismissed: (direction) {
          onDelete();
        },
        child: Card(
          elevation: 2,
          borderOnForeground: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            title: Text(
              task.text,
              style: TextStyle(
                decoration: task.completed
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            leading: const Icon(Icons.drag_handle),
            trailing: Checkbox(
              value: task.completed,
              onChanged: (value) => onToggleCompleted(),
            ),
          ),
        ),
      ),
    );
  }
}
