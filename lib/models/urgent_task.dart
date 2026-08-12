import 'task.dart';
import 'priority.dart';

// Deuxième sous-classe de Task. Elle représente une tâche urgente,
// avec un champ en plus (escalationLevel) et un describe() différent.
// Ça montre bien l'intérêt de l'héritage : deux classes qui partagent
// une base commune (Task) mais qui se comportent différemment.
class UrgentTask extends Task {
  // Champ propre à UrgentTask, qui n'existe pas dans la classe Task.
  final int escalationLevel; // niveau d'urgence, ex: 1 (léger) à 3 (critique)

  UrgentTask({
    required super.id,
    required super.title,
    required super.priority,
    required super.dueDate, // une tâche urgente a toujours une échéance
    this.escalationLevel = 1,
    super.isDone,
    super.createdAt,
  });

  // Version spécifique de describe() pour une tâche urgente.
  @override
  String describe() {
    final status = isDone ? '[x]' : '[ ]';
    return '$status 🔥 URGENT $title — échéance: ${dueDate!.toLocal()} '
        '(niveau $escalationLevel)';
  }

  // On redéfinit aussi toJson() pour ajouter le champ escalationLevel
  // en plus de ce que la classe parente (Task) sauvegarde déjà.
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson(); // on récupère d'abord le JSON "de base"
    json['escalationLevel'] = escalationLevel; // puis on ajoute notre champ
    return json;
  }

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      id: json['id'] as int,
      title: json['title'] as String,
      priority: Priority.values.byName(json['priority'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      // Si escalationLevel n'existe pas dans le JSON, on met 1 par défaut.
      escalationLevel: json['escalationLevel'] as int? ?? 1,
      isDone: json['isDone'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}