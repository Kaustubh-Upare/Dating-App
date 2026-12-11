import 'package:dating_app/features/auth/presentation/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('validateEmail rejects empty and malformed values', () {
    expect(validateEmail(''), isNotNull);
    expect(validateEmail('not-an-email'), isNotNull);
    expect(validateEmail('a@b'), isNotNull);
  });

  test('validateEmail accepts a normal address and trims whitespace', () {
    expect(validateEmail(' demo@dating.app '), isNull);
  });

  test('validateNewPassword enforces the minimum length', () {
    expect(validateNewPassword('short'), isNotNull);
    expect(validateNewPassword('longenough'), isNull);
  });
}
