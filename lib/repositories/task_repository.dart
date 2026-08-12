import '../models/task.dart';
import '../exceptions/task_exceptions.dart';
import 'repository.dart';

// TaskRepository implémente Repository<Task> : c'est notre
// utilisation concrète du générique, spécialisée pour les tâches.
class TaskRepository implements Repository<Task> {
  final List<Task> _tasks = [];

  @override
  List<Task> getAll() => List.unmodifiable(_tasks);

  @override
  Task? getById(int id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  @override
  void add(Task task) {
    _tasks.add(task);
  }

  @override
  void remove(int id) {
    final task = getById(id);
    if (task == null) {
      throw TaskNotFoundException(id);
    }
    _tasks.remove(task);
  }

  @override
  void update(Task updatedTask) {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index == -1) {
      throw TaskNotFoundException(updatedTask.id);
    }
    _tasks[index] = updatedTask;
  }

  // Marque une tâche comme terminée.
  void markAsDone(int id) {
    final task = getById(id);
    if (task == null) {
      throw TaskNotFoundException(id);
    }
    task.isDone = true;
  }

  // Retourne un nouvel id disponible (max existant + 1).
  int nextId() {
    if (_tasks.isEmpty) return 1;
    return _tasks.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
  }

  // Tri par priorité (high -> low).
  List<Task> sortedByPriority() {
    final sorted = List<Task>.from(_tasks);
    sorted.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    return sorted;
  }

  // Tri par date limite (les tâches sans date limite passent en dernier).
  List<Task> sortedByDueDate() {
    final sorted = List<Task>.from(_tasks);
    sorted.sort((a, b) {
      if (a.dueDate == null && b.dueDate == null) return 0;
      if (a.dueDate == null) return 1;
      if (b.dueDate == null) return -1;
      return a.dueDate!.compareTo(b.dueDate!);
    });
    return sorted;
  }
}