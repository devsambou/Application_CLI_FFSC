// Interface générique : Repository<T> peut être utilisé pour
// n'importe quel type d'objet (ici T = Task), pas seulement les tâches.
abstract class Repository<T> {
  List<T> getAll();
  T? getById(int id);
  void add(T item);
  void remove(int id);
  void update(T item);
}