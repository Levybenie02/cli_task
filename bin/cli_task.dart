import 'dart:io';

import 'package:cli_task/Storage/json_storage.dart';
import 'package:cli_task/model/task.dart';
import 'package:cli_task/model/urgent_task.dart';
import 'package:cli_task/repository/task_repository.dart';
import 'package:cli_task/service/task_service.dart';

void main() async {
  final service = TaskService(
    TaskRepository(JsonStorage("assets/data/tasks.json")),
  );

  await service.load();

  while (true) {
    print("\n===== TASK MANAGER =====");
    print("1 - Ajouter");
    print("2 - Lister");
    print("3 - Terminer");
    print("4 - Supprimer");
    print("5 - Quitter");

    stdout.write("Réponse : ");
    final choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        stdout.write("Titre : ");
        final title = stdin.readLineSync()!;

        print("\nChoisir une priorité :");
        print("1 - Low");
        print("2 - Medium");
        print("3 - High");

        stdout.write("Votre choix : ");
        final priorityChoice = stdin.readLineSync();

        stdout.write("Date limite (AAAA-MM-JJ): ");
        final deadlineInput = stdin.readLineSync();

        final deadline = (deadlineInput == null || deadlineInput.isEmpty)
            ? null
            : DateTime.parse(deadlineInput);

        Task task;

        switch (priorityChoice) {
          case "1":
            task = Task(
              id: service.getNextId(),
              title: title,

              priority: Priority.low,
              dueDate: deadline,
            );
            break;

          case "2":
            task = Task(
              id: service.getNextId(),
              title: title,
              priority: Priority.medium,
              dueDate: deadline,
            );
            break;

          case "3":
          default:
            task = UrgentTask(
              id: service.getNextId(),
              title: title,
              dueDate: deadline,
            );
        }

        await service.add(task);
        print("Tâche ajoutée !");
        break;

      case "2":
        for (final t in service.tasks) {
          print(
            "${t.id} | ${t.title} | ${t.priority.name} | ${t.completed} | ${t.dueDate ?? "-"}",
          );
        }
        break;

      case "3":
        stdout.write("Id : ");
        await service.complete(int.parse(stdin.readLineSync()!));
        break;

      case "4":
        stdout.write("Id : ");
        await service.delete(int.parse(stdin.readLineSync()!));
        break;

      case "5":
        exit(0);

      default:
        print("Choix invalide.");
    }
  }
}
