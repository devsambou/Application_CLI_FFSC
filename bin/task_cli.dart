import 'package:args/args.dart';

import '../lib/models/simple_task.dart';
import '../lib/models/urgent_task.dart';
import '../lib/models/priority.dart';
import '../lib/repositories/task_repository.dart';
import '../lib/services/storage_service.dart';
import '../lib/exceptions/task_exceptions.dart';

void main(List<String> arguments) {
  final storage = StorageService();
  final repository = TaskRepository();

  // On charge les tâches existantes depuis le fichier JSON au démarrage.
  try {
    final tasks = storage.load();
    for (final task in tasks) {
      repository.add(task);
    }
  } on TaskException catch (e) {
    print('Erreur au chargement : $e');
    return;
  }

  if (arguments.isEmpty) {
    printUsage();
    return;
  }

  final command = arguments[0];
  final rest = arguments.sublist(1);

  try {
    switch (command) {
      case 'add':
        handleAdd(repository, rest);
        break;
      case 'list':
        handleList(repository, rest);
        break;
      case 'done':
        handleDone(repository, rest);
        break;
      case 'remove':
        handleRemove(repository, rest);
        break;
      default:
        print('Commande inconnue : $command');
        printUsage();
        return;
    }
  } on TaskException catch (e) {
    print('Erreur : $e');
    return;
  }

  // On sauvegarde l'état à jour après chaque commande.
  storage.save(repository.getAll());
}

void printUsage() {
  print('''
Usage :
  task_cli add "<titre>" --priority=low|medium|high [--due=2026-08-20] [--urgent]
  task_cli list [--sort=priority|date]
  task_cli done <id>
  task_cli remove <id>
''');
}

void handleAdd(TaskRepository repository, List<String> args) {
  final parser = ArgParser()
    ..addOption('priority', defaultsTo: 'medium')
    ..addOption('due')
    ..addFlag('urgent', defaultsTo: false);

  if (args.isEmpty) {
    throw InvalidTaskDataException('le titre est obligatoire');
  }

  final title = args[0];
  final results = parser.parse(args.sublist(1));

  final priority = Priority.values.byName(results['priority'] as String);
  final dueArg = results['due'] as String?;
  final dueDate = dueArg != null ? DateTime.parse(dueArg) : null;
  final isUrgent = results['urgent'] as bool;

  final id = repository.nextId();

  if (isUrgent) {
    if (dueDate == null) {
      throw InvalidTaskDataException('une tâche urgente doit avoir --due');
    }
    repository.add(UrgentTask(
      id: id,
      title: title,
      priority: priority,
      dueDate: dueDate,
    ));
  } else {
    repository.add(SimpleTask(
      id: id,
      title: title,
      priority: priority,
      dueDate: dueDate,
    ));
  }

  print('Tâche ajoutée (id: $id)');
}

void handleList(TaskRepository repository, List<String> args) {
  final parser = ArgParser()..addOption('sort');
  final results = parser.parse(args);
  final sortBy = results['sort'] as String?;

  final tasks = switch (sortBy) {
    'priority' => repository.sortedByPriority(),
    'date' => repository.sortedByDueDate(),
    _ => repository.getAll(),
  };

  if (tasks.isEmpty) {
    print('Aucune tâche.');
    return;
  }

  for (final task in tasks) {
    print('${task.id}. ${task.describe()}');
  }
}

void handleDone(TaskRepository repository, List<String> args) {
  if (args.isEmpty) {
    throw InvalidTaskDataException('l\'id est obligatoire');
  }
  final id = int.parse(args[0]);
  repository.markAsDone(id);
  print('Tâche $id marquée comme terminée.');
}

void handleRemove(TaskRepository repository, List<String> args) {
  if (args.isEmpty) {
    throw InvalidTaskDataException('l\'id est obligatoire');
  }
  final id = int.parse(args[0]);
  repository.remove(id);
  print('Tâche $id supprimée.');
}