# TaskCLI

Application CLI de gestion de tâches en Dart pur (sans Flutter).

## Prérequis

- [Dart SDK](https://dart.dev/get-dart) installé (`dart --version` pour vérifier)

## Installation

```bash
git clone <url-du-repo>
cd task_cli
dart pub get
```

## Lancer l'application

Le programme s'exécute avec `dart run bin/task_cli.dart <commande> [options]`.

### Ajouter une tâche

```bash
dart run bin/task_cli.dart add "<titre>" --priority=low|medium|high [--due=YYYY-MM-DD] [--urgent]
```

Exemples :
```bash
dart run bin/task_cli.dart add "Réviser Dart" --priority=high
dart run bin/task_cli.dart add "Livrer BaaraPilot" --priority=high --due=2026-08-20 --urgent
```

- `--priority` : `low`, `medium` ou `high` (par défaut : `medium`)
- `--due` : date limite au format `YYYY-MM-DD` (optionnel)
- `--urgent` : crée une `UrgentTask` au lieu d'une `SimpleTask` (nécessite `--due`)

### Lister les tâches

```bash
dart run bin/task_cli.dart list [--sort=priority|date]
```

Exemples :
```bash
dart run bin/task_cli.dart list
dart run bin/task_cli.dart list --sort=priority
dart run bin/task_cli.dart list --sort=date
```

### Marquer une tâche comme terminée

```bash
dart run bin/task_cli.dart done <id>
```

Exemple :
```bash
dart run bin/task_cli.dart done 1
```

### Supprimer une tâche

```bash
dart run bin/task_cli.dart remove <id>
```

Exemple :
```bash
dart run bin/task_cli.dart remove 2
```

### Persistance

Les tâches sont automatiquement sauvegardées dans `tasks.json` à la racine du projet après chaque commande, et rechargées au lancement suivant. Aucune donnée n'est perdue entre deux exécutions.

## Lancer les tests

Le projet utilise le package [`test`](https://pub.dev/packages/test).

```bash
dart test
```

Cela exécute tous les tests unitaires du dossier `test/` :

- `test/models/task_test.dart` — sérialisation JSON et polymorphisme (`describe()`)
- `test/repositories/task_repository_test.dart` — logique CRUD du repository
- `test/services/storage_service_test.dart` — persistance fichier (round-trip save/load)

## Architecture

```
task_cli/
├── bin/
│   └── task_cli.dart              # Point d'entrée, parsing des commandes
├── lib/
│   ├── models/
│   │   ├── priority.dart          # enum Priority
│   │   ├── json_serializable.dart # interface
│   │   ├── task.dart              # classe abstraite
│   │   ├── simple_task.dart       # sous-classe (héritage)
│   │   ├── urgent_task.dart       # sous-classe (héritage)
│   │   └── task_factory.dart      # reconstruction depuis JSON
│   ├── exceptions/
│   │   └── task_exceptions.dart   # exceptions personnalisées
│   ├── repositories/
│   │   ├── repository.dart        # Repository<T> générique
│   │   └── task_repository.dart
│   └── services/
│       └── storage_service.dart   # persistance JSON
├── test/
│   ├── models/
│   ├── repositories/
│   └── services/
└── pubspec.yaml
```

## Points techniques

- **Héritage** : `Task` (classe abstraite) → `SimpleTask`, `UrgentTask`
- **Interface** : `JsonSerializable`, implémentée par `Task`
- **Générique** : `Repository<T>`, implémenté par `TaskRepository`
- **Exceptions personnalisées** : `TaskException` (base) → `TaskNotFoundException`, `InvalidTaskDataException`, `StorageException`

## Auteur

Sambou Tounkara ([@devsambou](https://github.com/devsambou))