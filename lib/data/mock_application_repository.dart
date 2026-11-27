import 'application.dart';
import 'application_repository.dart';
import 'mock_data.dart';
import 'result.dart';

// Фейковый сервер откликов: данные в памяти, но ведёт себя как сеть —
// отвечает с задержкой и умеет «падать» по переключателю.
class MockApplicationRepository implements ApplicationRepository {
  // свой список откликов — копия из mock_data.dart
  final List<Application> _applications = List.of(mockApplications);

  int _nextId = 1000;          // номер для новых откликов
  bool simulateError = false;  // переключатель «сломать сеть»

  static const _latency = Duration(milliseconds: 800);
  static const _errNetwork = 'Server not responding — try again';
  static const _errNotFound = 'Application does not exist';

  // 1) все отклики
  @override
  Future<Result<List<Application>>> fetchAll() async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    return Ok(List.of(_applications));
  }

  // 2) один отклик по номеру
  @override
  Future<Result<Application>> fetchById(int id) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _applications.indexWhere((a) => a.id == id);
    if (index == -1) return const Err(_errNotFound);
    return Ok(_applications[index]);
  }

  // 3) добавить новый — номер даёт хранилище
  @override
  Future<Result<Application>> create(Application application) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final created = application.copyWith(id: _nextId++);
    _applications.add(created);
    return Ok(created);
  }

  // 4) изменить
  @override
  Future<Result<Application>> update(Application application) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _applications.indexWhere((a) => a.id == application.id);
    if (index == -1) return const Err(_errNotFound);
    _applications[index] = application;
    return Ok(application);
  }

  // 5) удалить
  @override
  Future<Result<void>> delete(int id) async {
    await Future.delayed(_latency);
    if (simulateError) return const Err(_errNetwork);
    final index = _applications.indexWhere((a) => a.id == id);
    if (index == -1) return const Err(_errNotFound);
    _applications.removeAt(index);
    return const Ok(null);
  }
}