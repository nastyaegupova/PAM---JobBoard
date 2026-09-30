import 'package:pam1/dart_exercises.dart';

Future<void> main() async {
  print('E1: ${parseOrDefault('42', 0)}, ${parseOrDefault('abc', 0)}, '
      '${parseOrDefault(null, 7)}, ${parseOrDefault('7.5', -1)}');
  print('E2: ${promotedAverage([9, 4, 7, 10, 3, 5])}, '
      '${promotedAverage([10, 10, 9])}, ${promotedAverage([3, 4, 2])}');
  print('E3: ${formatPrice(12.5)}, '
      '${formatPrice(99.999, currency: 'EUR')}, '
      '${formatPrice(7.5, currency: 'USD', decimals: 1)}');
  print('E4: ${Student('Ana Rusu', 'TI-231')}');
  print('E4 guest: ${Student.guest()}');
  print('E4 equal: ${Student('Ana Rusu', 'TI-231') == Student('Ana Rusu', 'TI-231')}');

  CartService().addItem('Paracetamol');
  AuthService().login('ana.rusu');

  print('Загружается профиль пользователя ana.rusu...');
  print(await fetchProfile('ana.rusu'));
  print('Готово.');
}
