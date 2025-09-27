import 'package:flutter/material.dart';

import 'data/helper_data.dart';
import 'models/task.dart';
import 'widgets/task_item.dart';

class InteractiveDismissibleList extends StatefulWidget {
  const InteractiveDismissibleList({super.key});

  @override
  State<InteractiveDismissibleList> createState() =>
      _InteractiveDismissibleListState();
}

class _InteractiveDismissibleListState
    extends State<InteractiveDismissibleList> {
  List<Task> tasks = List.from(HelperData.tasks);

  void _reorderTasks(int oldIndex, int newIndex) {
    setState(() {
      if (oldIndex < newIndex) {
        newIndex -= 1;
      }
      final task = tasks.removeAt(oldIndex);
      tasks.insert(newIndex, task);
    });
  }

  void _deleteTask(int index) {
    final deletedTask = tasks[index];
    final deletedIndex = index;

    setState(() {
      tasks.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Task "${deletedTask.text}" has been deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              tasks.insert(deletedIndex, deletedTask);
            });
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _toggleTaskCompleted(int index) {
    setState(() {
      tasks[index] = tasks[index].copyWith(completed: !tasks[index].completed);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager'), centerTitle: true),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length,
        onReorder: _reorderTasks,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return TaskItem(
            key: ValueKey(task.id),
            task: task,
            index: index,
            onToggleCompleted: () {
              _toggleTaskCompleted(index);
            },
            onDelete: () {
              _deleteTask(index);
            },
          );
        },
      ),
    );
  }
}
