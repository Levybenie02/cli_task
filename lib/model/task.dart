import 'package:cli_task/interface/serializable.dart';

enum Priority { low, medium, high }

class Task implements Serializable {
  int id;
  String title;
  String type;
  Priority priority;
  DateTime? dueDate;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.priority,
    this.type = "normal",
    this.dueDate,
    this.completed = false,
  });

  void markCompleted() {
    completed = true;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "type": type,
      "priority": priority.name,
      "dueDate": dueDate?.toIso8601String(),
      "completed": completed,
    };
  }
}
