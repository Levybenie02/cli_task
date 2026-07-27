import 'task.dart';

class NormalTask extends Task {
  NormalTask({
    required super.id,
    required super.title,
    super.dueDate,
    super.completed,
    required super.priority,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "type": "normal",
      "id": id,
      "title": title,
      "priority": priority.name,
      "dueDate": dueDate?.toIso8601String(),
      "completed": completed,
    };
  }

  factory NormalTask.fromJson(Map<String, dynamic> json) {
    return NormalTask(
      id: json["id"],
      title: json["title"],
      dueDate: json["dueDate"] == null ? null : DateTime.parse(json["dueDate"]),
      completed: json["completed"],
      priority: Priority.values.byName(json["priority"]),
    );
  }
}
