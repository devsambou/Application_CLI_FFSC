// Ce fichier regroupe toutes nos exceptions "faites maison".
// Une exception personnalisée permet d'avoir des messages d'erreur
// clairs et spécifiques à notre application, plutôt que des erreurs
// génériques de Dart.

// Classe de base pour TOUTES nos exceptions liées aux tâches.
// "implements Exception" veut dire qu'on respecte le contrat de
// l'interface Exception fournie par Dart (comme JsonSerializable
// plus tôt, mais cette fois c'est une interface du langage lui-même).
class TaskException implements Exception {
  final String message;

  TaskException(this.message);

  // @override permet de redéfinir toString(), la méthode qui est
  // appelée automatiquement quand on essaie d'afficher l'objet
  // (par exemple avec print(exception)).
  @override
  String toString() => 'TaskException: $message';
}

// Cette exception sera levée quand on cherche une tâche par son id
// et qu'elle n'existe pas dans le repository.
// "extends TaskException" veut dire qu'on hérite du comportement
// de base (le champ message, le toString), et qu'on personnalise
// juste le message envoyé.
class TaskNotFoundException extends TaskException {
  TaskNotFoundException(int id)
      : super('Aucune tâche trouvée avec l\'id $id');
  // Le ":" ici permet d'appeler le constructeur de la classe parente
  // (TaskException) avant que le nôtre ne s'exécute.
}

// Cette exception sera levée si les données lues depuis le fichier
// JSON sont invalides ou incomplètes (ex: type de tâche inconnu,
// champ obligatoire manquant, etc.)
class InvalidTaskDataException extends TaskException {
  InvalidTaskDataException(String reason)
      : super('Données de tâche invalides : $reason');
}

// Cette exception sera levée en cas de problème lors de la lecture
// ou de l'écriture du fichier JSON sur le disque
// (fichier corrompu, permissions refusées, etc.)
class StorageException extends TaskException {
  StorageException(String reason)
      : super('Erreur de persistance : $reason');
}