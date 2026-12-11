import 'package:dating_app/features/auth/domain/age.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 11);

  test('accepts someone who turns 18 today', () {
    expect(isAtLeast18(DateTime(2008, 12, 11), now), isTrue);
  });

  test('rejects someone one day short of 18', () {
    expect(isAtLeast18(DateTime(2008, 12, 12), now), isFalse);
  });

  test('rejects someone born a year later', () {
    expect(isAtLeast18(DateTime(2009, 1, 1), now), isFalse);
  });

  test('accepts a clearly older birth date', () {
    expect(isAtLeast18(DateTime(1995, 5, 20), now), isTrue);
  });
}
