import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/auth/domain/auth_validators.dart';

void main() {
  group('email', () {
    test('empty', () => expect(AuthValidators.email('  '), EmailError.empty));
    test('invalid', () {
      expect(AuthValidators.email('ada'), EmailError.invalid);
      expect(AuthValidators.email('ada@mail'), EmailError.invalid);
    });
    test('valid (trimmed)', () {
      expect(AuthValidators.email(' ada@example.com '), isNull);
    });
  });

  group('password', () {
    test('empty', () => expect(AuthValidators.password(''), PasswordError.empty));
    test('too short', () {
      expect(AuthValidators.password('12345'), PasswordError.tooShort);
    });
    test('valid', () => expect(AuthValidators.password('123456'), isNull));
  });

  group('displayName', () {
    test('empty', () {
      expect(AuthValidators.displayName('   '), DisplayNameError.empty);
    });
    test('too long', () {
      expect(AuthValidators.displayName('a' * 31), DisplayNameError.tooLong);
    });
    test('valid', () => expect(AuthValidators.displayName('Ada'), isNull));
  });
}
