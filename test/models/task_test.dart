import 'package:test/test.dart';
import 'package:task_cli/models/simple_task.dart';
import 'package:task_cli/models/urgent_task.dart';
import 'package:task_cli/models/priority.dart';

void main() {
  group('Task - sérialisation', () {
    test('SimpleTask toJson() puis fromJson() donne un objet équivalent', () {
      final original = SimpleTask(
        id: 1,
        title: 'Réviser Dart',
        priority: Priority.high,
      );

      final json = original.toJson();
      final restored = SimpleTask.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.priority, original.priority);
      expect(restored.isDone, original.isDone);
    });
  });

  group('Task - polymorphisme', () {
    test('describe() est différent entre SimpleTask et UrgentTask', () {
      final simple = SimpleTask(
        id: 1,
        title: 'Tâche normale',
        priority: Priority.low,
      );

      final urgent = UrgentTask(
        id: 2,
        title: 'Tâche urgente',
        priority: Priority.high,
        dueDate: DateTime(2026, 8, 20),
      );

      // Les deux héritent de Task mais describe() se comporte différemment.
      expect(simple.describe(), contains('Tâche normale'));
      expect(urgent.describe(), contains('URGENT'));
      expect(simple.describe(), isNot(equals(urgent.describe())));
    });
  });
}