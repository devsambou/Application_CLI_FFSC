import 'task.dart';
import 'priority.dart';

// "extends Task" veut dire que SimpleTask HÉRITE de tout ce qui est
// dans Task (les champs id, title, priority, etc.) et doit
// obligatoirement écrire la méthode describe() puisque Task
// l'a laissée abstraite (sans contenu).
class SimpleTask extends Task {
  // "super.id" etc. veut dire : "prends ce paramètre et transmets-le
  // directement au constructeur de la classe parente (Task)".
  SimpleTask({
    required super.id,
    required super.title,
    required super.priority,
    super.isDone,
    super.dueDate,
    super.createdAt,
  });

  // Ici on écrit VRAIMENT le contenu de describe() pour ce type de tâche.
  @override
  String describe() {
    final status = isDone ? '[x]' : '[ ]';
    return '$status $title (${priority.name})';
  }

  // "factory" = un constructeur un peu spécial, utilisé ici pour
  // construire un objet SimpleTask à partir d'un Map JSON
  // (c'est-à-dire faire l'opération inverse de toJson()).
  factory SimpleTask.fromJson(Map<String, dynamic> json) {
    return SimpleTask(
      id: json['id'] as int,
      title: json['title'] as String,
      // .byName() retrouve la bonne valeur d'enum à partir d'un texte
      priority: Priority.values.byName(json['priority'] as String),
      isDone: json['isDone'] as bool,
      // Si dueDate existe dans le JSON, on la convertit en DateTime,
      // sinon on garde "null".
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'])
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}