import 'package:flutter/foundation.dart';

import '../data/application.dart';
import '../data/application_repository.dart';
import '../data/result.dart';

// Модель откликов: как VacancyModel (load + три состояния),
// плюс мутации add / remove — через хранилище, с извещением экранов.
class ApplicationsModel extends ChangeNotifier {
  ApplicationsModel(this._repository); // хранилище приходит снаружи (DI)

  final ApplicationRepository _repository; // тип — интерфейс, не mock

  bool _loading = false;
  String? _error;
  List<Application> _applications = const [];

  bool get isLoading => _loading;
  String? get error => _error;
  List<Application> get applications => List.unmodifiable(_applications);
  int get count => _applications.length; // для цифры на вкладке

  // загрузить отклики — точно как в VacancyModel
  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();

    switch (await _repository.fetchAll()) {
      case Ok(:final value):
        _applications = value;
      case Err(:final msg):
        _error = msg;
    }

    _loading = false;
    notifyListeners();
  }

  // ДОБАВИТЬ отклик.
  Future<String?> add(Application draft) async {
    switch (await _repository.create(draft)) { // просим сервер сохранить отклик
      case Ok(:final value):
        _applications = [..._applications, value]; // с номером от хранилища
        notifyListeners();                          // все экраны узнают
        return null;
      case Err(:final msg):
        return msg; // список не трогаем — экран сам решит, что показать
    }
  }

  // УДАЛИТЬ отклик. Та же логика: null — ок, текст — ошибка.
  Future<String?> remove(int id) async {
    switch (await _repository.delete(id)) {
      case Ok():
        _applications = _applications.where((a) => a.id != id).toList(); // а заче
        notifyListeners();
        return null;
      case Err(:final msg):
        return msg;
    }
  }
}