import '../models/task.dart';

class HelperData {
  static List<Task> get tasks => [
    Task(id: '1', text: 'Complete Flutter assignment'),
    Task(id: '2', text: 'Review widget documentation'),
    Task(id: '3', text: 'Practice widget catalog'),
  ];
}
