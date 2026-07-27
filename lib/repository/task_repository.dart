 
import 'package:cli_task/Storage/json_storage.dart';
import 'package:cli_task/model/urgent_task.dart';

import '../model/task.dart';
 

abstract class Repository<T> {
  Future<List<T>> getAll();

  Future<void> save(List<T> data);
}



class TaskRepository extends Repository<Task> {

  final JsonStorage storage;

  TaskRepository(this.storage);

  @override
  Future<List<Task>> getAll() async {

    final json = await storage.read();

    return json
        .map<Task>((e) => UrgentTask.fromJson(e))
        .toList();
  }

  @override
  Future<void> save(List<Task> tasks) async {

    await storage.write(
      tasks.map((e) => e.toJson()).toList(),
    );
  }
}