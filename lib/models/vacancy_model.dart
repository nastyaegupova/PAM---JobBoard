import 'package:flutter/foundation.dart';   // ChangeNotifier
import '../data/result.dart';               // Ok и Err
import '../data/vacancy.dart';              // класс Vacancy
import '../data/vacancy_repository.dart';   // интерфейс сервера

import 'package:flutter/foundation.dart';

import '../data/result.dart';
import '../data/vacancy.dart';
import '../data/vacancy_repository.dart';

// модель, как SavedJobsModel, умеет сообщать экранам.
class VacancyModel extends ChangeNotifier {
  // передае ей наш сервер
  VacancyModel(this._repository);

  // модель запоминает этот сервер, чтобы потом у него просить.
  final VacancyRepository _repository;
// 1 переменные объявляем
  bool _loading = false;               // идёт загрузка?
  String? _error;                      // текст ошибки (null — ошибки нет)
  List<Vacancy> _vacancies = const []; // загруженные вакансии

// 3 объявляем гетеры , отсюда Josb_screen читает данные
  bool get isLoading => _loading;
  String? get error => _error;
  List<Vacancy> get vacancies => List.unmodifiable(_vacancies);

  // попросить вакансии у хранилища
  Future<void> load() async {
    _loading = true;//Ставим «идёт загрузка» = да.
    _error = null;// Стираем старую ошибку, если была.
    notifyListeners(); // экран показывает кружок загрузки

    //2 просим у сервера все вакансии.
    switch (await _repository.fetchAll()) {
      case Ok(:final value):
        _vacancies = value;  // пришли вакансии
      case Err(:final msg):
        _error = msg;        // пришла ошибка
    }
// заканчиваем загрузку
    _loading = false;
    notifyListeners(); // экран показывает список ИЛИ ошибку
  }

  // найти вакансию по номеру среди загруженных (для экрана деталей)
  Vacancy? byId(int id) {
    for (final v in _vacancies) {
      if (v.id == id) return v;
    }
    return null;
  }
}