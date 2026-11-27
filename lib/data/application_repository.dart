import 'application.dart';
import 'result.dart';

// Контракт: ЧТО можно попросить у хранилища откликов (а не КАК это сделано).
// Сейчас его выполняет mock, на L5 — настоящий сервер.
abstract class ApplicationRepository {
  Future<Result<List<Application>>> fetchAll();                // все отклики
  Future<Result<Application>> fetchById(int id);               // один по номеру
  Future<Result<Application>> create(Application application); // добавить
  Future<Result<Application>> update(Application application); // изменить
  Future<Result<void>> delete(int id);                         // удалить
}