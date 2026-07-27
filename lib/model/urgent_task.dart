import 'task.dart';

class UrgentTask extends Task {

  UrgentTask({
    required super.id,
    required super.title,
    super.dueDate,
    super.completed,
  }) : super(priority: Priority.high);

  @override
  Map<String, dynamic> toJson() {
    return {
      "type": "urgent",
      "id": id,
      "title": title,
      "priority": priority.name,
      "dueDate": dueDate?.toIso8601String(),
      "completed": completed
    };
  }

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      id: json["id"],
      title: json["title"],
      dueDate: json["dueDate"] == null
          ? null
          : DateTime.parse(json["dueDate"]),
      completed: json["completed"],
    );
  }
}