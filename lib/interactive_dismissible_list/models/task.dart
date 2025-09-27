class Task {
  final String id;
  final String text;
  final bool completed;

  Task({required this.id, required this.text, this.completed = false});

  Task copyWith({String? id, String? text, bool? completed}) {
    return Task(
      id: id ?? this.id,
      text: text ?? this.text,
      completed: completed ?? this.completed,
    );
  }
}
