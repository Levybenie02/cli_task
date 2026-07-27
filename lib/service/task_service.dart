import 'package:cli_task/exception/task_exception.dart';
import 'package:cli_task/model/task.dart';

import '../repository/task_repository.dart';

class TaskService {
  final TaskRepository repository;

  List<Task> tasks = [];

  TaskService(this.repository);

  int getNextId() => tasks.isEmpty
      ? 1
      : tasks.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  Future<void> load() async {
    tasks = await repository.getAll();
  }

  Future<void> add(Task task) async {
    tasks.add(task);
    await repository.save(tasks);
  }

  Future<void> delete(int id) async {
    final task = tasks.where((e) => e.id == id);

    if (task.isEmpty) {
      throw TaskException("Task not found");
    }

    tasks.removeWhere((e) => e.id == id);

    await repository.save(tasks);
  }

  Future<void> complete(int id) async {
    final task = tasks.where((e) => e.id == id);

    if (task.isEmpty) {
      throw TaskException("Task not found");
    }

    task.first.markCompleted();

    await repository.save(tasks);
  }

  List<Task> sortByPriority() {
    final copy = [...tasks];

    copy.sort((a, b) => b.priority.index.compareTo(a.priority.index));

    return copy;
  }

  List<Task> sortByDate() {
    final copy = [...tasks];

    copy.sort((a, b) {
      if (a.dueDate == null) return 1;
      if (b.dueDate == null) return -1;

      return a.dueDate!.compareTo(b.dueDate!);
    });

    return copy;
  }
}
