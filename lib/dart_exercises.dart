/// Solutions for Laboratory 1, Part B (Dart language exercises).

int parseOrDefault(String? input, int fallback) {
  return int.tryParse(input ?? '') ?? fallback;
}

double promotedAverage(List<int> grades) {
  final promoted = grades.where((grade) => grade >= 5).toList();
  if (promoted.isEmpty) return 0.0;
  return promoted.map((grade) => grade.toDouble()).reduce((a, b) => a + b) /
      promoted.length;
}

String formatPrice(
  double amount, {
  String currency = 'MDL',
  int decimals = 2,
}) {
  return '${amount.toStringAsFixed(decimals)} $currency';
}

class Student {
  const Student(this.name, this.group);

  const Student.guest() : name = 'Guest', group = '—';

  final String name;
  final String group;

  @override
  String toString() => 'Student($name, $group)';

  @override
  bool operator ==(Object other) {
    return other is Student && other.name == name && other.group == group;
  }

  @override
  int get hashCode => Object.hash(name, group);
}

mixin Loggable {
  void log(String msg) {
    print('[$runtimeType] $msg');
  }
}

class CartService with Loggable {
  void addItem(String item) {
    log('товар добавлен: $item');
  }
}

class AuthService with Loggable {
  void login(String username) {
    log('пользователь вошёл: $username');
  }
}

Future<String> fetchProfile(String username) async {
  await Future<void>.delayed(const Duration(seconds: 2));
  return 'Профиль: $username, группа TI-231, решено упражнений: 42';
}
