import 'package:test/test.dart';
import 'package:task_cli/models/simple_task.dart';
import 'package:task_cli/models/priority.dart';
import 'package:task_cli/repositories/task_repository.dart';
import 'package:task_cli/exceptions/task_exceptions.dart';

void main() {
  group('TaskRepository', () {
    late TaskRepository repository;

    // setUp() s'exécute avant chaque test, pour repartir d'un état propre.
    setUp(() {
      repository = TaskRepository();
    });

    test('add() puis getAll() contient bien la tâche ajoutée', () {
      final task = SimpleTask(id: 1, title: 'Test', priority: Priority.low);
      repository.add(task);

      expect(repository.getAll().length, 1);
      expect(repository.getAll().first.title, 'Test');
    });

    test('remove() avec un id inexistant lève TaskNotFoundException', () {
      expect(
        () => repository.remove(999),
        throwsA(isA<TaskNotFoundException>()),
      );
    });

    test('markAsDone() change bien le statut isDone', () {
      final task = SimpleTask(id: 1, title: 'Test', priority: Priority.medium);
      repository.add(task);

      repository.markAsDone(1);

      expect(repository.getById(1)!.isDone, isTrue);
    });
  });
}