import 'package:cli_task/exception/task_exception.dart';
import 'package:cli_task/model/task.dart';
import 'package:cli_task/model/urgent_task.dart';
import 'package:test/test.dart';

void main() {
  test('Créer une tâche', () {
    final task = UrgentTask(id: 1, title: 'Réviser');
    expect(task.title, 'Réviser');
  });

  test('Priorité urgente', () {
    final task = UrgentTask(id: 1, title: 'Urgent');
    expect(task.priority, Priority.high);
  });

  test('Marquer comme terminée', () {
    final task = UrgentTask(id: 1, title: 'Projet');
    task.markCompleted();
    expect(task.completed, true);
  });

  test('Conversion JSON', () {
    final task = UrgentTask(id: 1, title: 'JSON');
    expect(task.toJson()['title'], 'JSON');
  });

  test('Exception personnalisée', () {
    expect(() => throw TaskException('Erreur'), throwsA(isA<TaskException>()));
  });
}
