import 'package:flutter_test/flutter_test.dart';
import 'package:pam1/dart_exercises.dart';

void main() {
  test('E1 parses nullable input with a fallback', () {
    expect(parseOrDefault('42', 0), 42);
    expect(parseOrDefault('abc', 0), 0);
    expect(parseOrDefault(null, 7), 7);
    expect(parseOrDefault('7.5', -1), -1);
  });

  test('E2 calculates the promoted average', () {
    expect(promotedAverage([9, 4, 7, 10, 3, 5]), 7.75);
    expect(promotedAverage([10, 10, 9]), closeTo(9.666666666666666, 0.000001));
    expect(promotedAverage([3, 4, 2]), 0.0);
  });

  test('E3 formats a price', () {
    expect(formatPrice(12.5), '12.50 MDL');
    expect(formatPrice(99.999, currency: 'EUR'), '100.00 EUR');
    expect(formatPrice(7.5, currency: 'USD', decimals: 1), '7.5 USD');
  });

  test('E4 uses value equality', () {
    expect(Student('Ana Rusu', 'TI-231'), Student('Ana Rusu', 'TI-231'));
    expect(Student.guest().toString(), 'Student(Guest, —)');
    expect({Student('Ana Rusu', 'TI-231'), Student('Ana Rusu', 'TI-231')},
        hasLength(1));
  });
}
