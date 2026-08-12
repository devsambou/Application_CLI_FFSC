// Ceci est notre INTERFACE.
// En Dart, il n'y a pas de mot-clé "interface" comme en Java.
// On utilise simplement une classe abstraite : toute classe qui
// écrit "implements JsonSerializable" DOIT fournir sa propre
// méthode toJson().
abstract class JsonSerializable {
  Map<String, dynamic> toJson();
}