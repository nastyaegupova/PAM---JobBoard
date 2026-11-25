import 'package:flutter/foundation.dart'; // ChangeNotifier — это НЕ виджет
import '../data/vacancy.dart'; // только класс Vacancy

// даёт модели notifyListeners()
class SavedJobsModel extends ChangeNotifier {
  // хранит сохранённые вакансии
  final List<Vacancy> _items = [];

  // 2) Экранам нужно его видеть, поэтому делаем геттер только для чтения (items)
  List<Vacancy> get items => List.unmodifiable(_items);
//сколько сохранено
  int get count => _items.length;
//5 Нельзя добавлять дубли, поэтому есть функция contains.
  bool contains(int id) => _items.any((v) => v.id == id);
// 3) добавить, если ещё нет, и сообщить экранам
  void add(Vacancy vacancy) {
    if (contains(vacancy.id)) return; // уже сохранена — ничего не меняем
    _items.add(vacancy);
    notifyListeners(); // 4) после каждого изменения — извещаем все экраны
  }

  void remove(int id) {
    _items.removeWhere((v) => v.id == id);
    notifyListeners();
  }
}