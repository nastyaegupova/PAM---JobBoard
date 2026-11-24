import 'mock_data.dart';
import 'result.dart';
import 'vacancy.dart';
import 'vacancy_repository.dart';

// Фейковое хранилище: данные в памяти, но ведёт себя как сеть —
// отвечает с задержкой и умеет «падать» по переключателю.
class MockVacancyRepository implements VacancyRepository {
  // свой список вакансий — копия из mock_data.dart
  final List<Vacancy> _vacancies = List.of(mockVacancies);

  int _nextId = 1000;           // номер для новых вакансий (больше любого из списка)
  bool simulateError = false;   // переключатель «сломать сеть»

  static const _latency = Duration(milliseconds: 800);       // задержка 0,8 сек
  static const _errNetwork = 'Server not responding — try again';
  static const _errNotFound = 'Vacancy does not exist';

  // 1) все вакансии
  @override
  Future<Result<List<Vacancy>>> fetchAll() async {
    await Future.delayed(_latency);              // ждём, как будто интернет
    if (simulateError) return const Err(_errNetwork);
    return Ok(List.of(_vacancies));              // отдаём КОПИЮ списка
  }

  // 2) одна вакансия по номеру
  @override
  Future<Result<Vacancy>> fetchById(int id) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _vacancies.indexWhere((v) => v.id == id);
    if (index == -1) return const Err(_errNotFound);   // не нашли
    return Ok(_vacancies[index]);
  }

  // 3) добавить новую
  @override
  Future<Result<Vacancy>> create(Vacancy vacancy) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final created = vacancy.copyWith(id: _nextId++);  // хранилище даёт номер
    _vacancies.add(created);
    return Ok(created);
  }

  // 4) изменить
  @override
  Future<Result<Vacancy>> update(Vacancy vacancy) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _vacancies.indexWhere((v) => v.id == vacancy.id);
    if (index == -1) return const Err(_errNotFound);
    _vacancies[index] = vacancy;                      // заменили
    return Ok(vacancy);
  }

  // 5) удалить
  @override
  Future<Result<void>> delete(int id) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _vacancies.indexWhere((v) => v.id == id);
    if (index == -1) return const Err(_errNotFound);
    _vacancies.removeAt(index);
    return const Ok(null);                            // удалили, отдавать нечего
  }
}