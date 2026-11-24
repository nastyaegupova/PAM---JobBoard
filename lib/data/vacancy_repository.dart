import 'result.dart';
import 'vacancy.dart';

// Контракт: ЧТО можно попросить у хранилища вакансий (а не КАК это сделано).
// Сейчас его выполняет mock, на L5 — настоящий сервер. Экраны не меняются.
abstract class VacancyRepository {
  Future<Result<List<Vacancy>>> fetchAll();        // все вакансии
  Future<Result<Vacancy>> fetchById(int id);       // одна по номеру
  Future<Result<Vacancy>> create(Vacancy vacancy); // добавить
  Future<Result<Vacancy>> update(Vacancy vacancy); // изменить
  Future<Result<void>> delete(int id);             // удалить
}