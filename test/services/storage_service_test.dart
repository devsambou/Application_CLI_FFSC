import 'dart:io';
import 'package:test/test.dart';
import 'package:task_cli/models/simple_task.dart';
import 'package:task_cli/models/priority.dart';
import 'package:task_cli/services/storage_service.dart';

void main() {
  group('StorageService', () {
    // On utilise un fichier de test séparé pour ne pas toucher au vrai tasks.json.
    final testFilePath = 'test_tasks.json';
    late StorageService storage;

    setUp(() {
      storage = StorageService(filePath: testFilePath);
    });

    // tearDown() s'exécute après chaque test, pour nettoyer.
    tearDown(() {
      final file = File(testFilePath);
      if (file.existsSync()) file.deleteSync();
    });

    test('save() puis load() retrouve les mêmes tâches (round-trip)', () {
      final task = SimpleTask(id: 1, title: 'Persistance', priority: Priority.high);

      storage.save([task]);
      final loaded = storage.load();

      expect(loaded.length, 1);
      expect(loaded.first.title, 'Persistance');
      expect(loaded.first.id, 1);
    });

    test('load() sur un fichier inexistant retourne une liste vide', () {
      final loaded = storage.load();
      expect(loaded, isEmpty);
    });
  });
}