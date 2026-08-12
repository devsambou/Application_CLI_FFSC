import 'dart:convert';
import 'dart:io';

import '../models/task.dart';
import '../models/task_factory.dart';
import '../exceptions/task_exceptions.dart';

// Gère la lecture et l'écriture des tâches dans un fichier JSON local.
class StorageService {
  final String filePath;

  StorageService({this.filePath = 'tasks.json'});

  // Sauvegarde la liste de tâches dans le fichier.
  void save(List<Task> tasks) {
    try {
      final file = File(filePath);
      final jsonList = tasks.map((t) => t.toJson()).toList();
      final jsonString = jsonEncode(jsonList);
      file.writeAsStringSync(jsonString);
    } catch (e) {
      throw StorageException('Impossible d\'écrire le fichier : $e');
    }
  }

  // Charge la liste de tâches depuis le fichier.
  // Si le fichier n'existe pas encore, retourne une liste vide.
  List<Task> load() {
    final file = File(filePath);

    if (!file.existsSync()) {
      return [];
    }

    try {
      final content = file.readAsStringSync();
      if (content.trim().isEmpty) return [];

      final jsonList = jsonDecode(content) as List;
      return jsonList
          .map((json) => TaskFactory.fromJson(json as Map<String, dynamic>))
          .toList();
    } on InvalidTaskDataException {
      rethrow; // on relève l'exception telle quelle, elle est déjà claire
    } catch (e) {
      throw StorageException('Fichier JSON corrompu ou illisible : $e');
    }
  }
}