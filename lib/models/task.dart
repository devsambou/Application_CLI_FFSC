import 'priority.dart';
import 'json_serializable.dart';

// "abstract class" veut dire qu'on ne peut JAMAIS créer un objet
// Task directement (ex: Task() est interdit).
// Task sert uniquement de "modèle de base" pour d'autres classes
// qui vont hériter d'elle (SimpleTask, UrgentTask...).
//
// "implements JsonSerializable" veut dire que cette classe respecte
// le contrat de l'interface : elle doit avoir une méthode toJson().
abstract class Task implements JsonSerializable {
  // Les champs communs à TOUTES les tâches, quel que soit leur type.
  final int id;              // identifiant unique de la tâche
  final String title;        // titre de la tâche
  final Priority priority;   // priorité (low / medium / high)
  bool isDone;                // est-ce que la tâche est terminée ?
  final DateTime? dueDate;   // date limite (le "?" veut dire que c'est optionnel)
  final DateTime createdAt;  // date de création (remplie automatiquement)

  // Constructeur de la classe de base.
  // Les sous-classes vont appeler ce constructeur avec "super(...)".
  Task({
    required this.id,
    required this.title,
    required this.priority,
    this.isDone = false, // par défaut, une nouvelle tâche n'est pas terminée
    this.dueDate,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
  // Si aucune date de création n'est donnée, on prend la date/heure actuelle.

  // Méthode ABSTRAITE : elle n'a pas de corps ici.
  // Chaque sous-classe (SimpleTask, UrgentTask) devra écrire
  // SA PROPRE version de cette méthode.
  // C'est ce qu'on appelle le "polymorphisme" : le même appel
  // describe() donnera un résultat différent selon le type réel de l'objet.
  String describe();

  // Méthode qui transforme notre objet Task en un Map,
  // pour pouvoir ensuite l'écrire facilement dans un fichier JSON.
  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'priority': priority.name, // .name transforme l'enum en String
      'isDone': isDone,
      'dueDate': dueDate?.toIso8601String(), // format texte standard pour les dates
      'createdAt': createdAt.toIso8601String(),
      // On sauvegarde le type réel de la classe (SimpleTask ou UrgentTask)
      // pour pouvoir recréer le bon objet plus tard, quand on relira le fichier.
      'type': runtimeType.toString(),
    };
  }
}