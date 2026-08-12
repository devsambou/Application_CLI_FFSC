import 'task.dart';
import 'simple_task.dart';
import 'urgent_task.dart';
import '../exceptions/task_exceptions.dart';

// Cette classe a un seul but : regarder le champ "type" sauvegardé
// dans le JSON et décider quelle classe recréer (SimpleTask ou UrgentTask).
// On la met dans un fichier à part pour éviter les problèmes d'import
// entre task.dart, simple_task.dart et urgent_task.dart.
class TaskFactory {
  // "static" veut dire qu'on peut appeler cette méthode sans créer
  // d'objet TaskFactory : TaskFactory.fromJson(...)
  static Task fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;

    switch (type) {
      case 'UrgentTask':
        return UrgentTask.fromJson(json);
      case 'SimpleTask':
        return SimpleTask.fromJson(json);
      default:
        // Si le type ne correspond à rien de connu, on lève une
        // exception personnalisée (créée à l'étape suivante).
        throw InvalidTaskDataException('Type de tâche inconnu: $type');
    }
  }
}