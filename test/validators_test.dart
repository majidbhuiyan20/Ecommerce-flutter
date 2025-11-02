import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_flutter/core/utils/validators.dart';

void main() {
  group('Validators Tests', () {
    group('Email Validation', () {
      test('should return null for valid email', () {
        expect(Validators.validateEmail('test@example.com'), null);
        expect(Validators.validateEmail('user.name@domain.co.uk'), null);
        expect(Validators.validateEmail('test123@test.com'), null);
      });

      test('should return error for invalid email', () {
        expect(Validators.validateEmail('invalid'), isNotNull);
        expect(Validators.validateEmail('test@'), isNotNull);
        expect(Validators.validateEmail('@example.com'), isNotNull);
        expect(Validators.validateEmail('test@.com'), isNotNull);
      });

      test('should return error for empty email', () {
        expect(Validators.validateEmail(''), 'Email is required');
        expect(Validators.validateEmail(null), 'Email is required');
      });
    });

    group('Password Validation', () {
      test('should return null for valid password', () {
        expect(Validators.validatePassword('Test1234'), null);
        expect(Validators.validatePassword('MyPassword123'), null);
        expect(Validators.validatePassword('Secure@Pass1'), null);
      });

      test('should return error for short password', () {
        expect(Validators.validatePassword('Test1'), isNotNull);
        expect(Validators.validatePassword('Pass12'), isNotNull);
      });

      test('should return error for password without uppercase', () {
        expect(Validators.validatePassword('test1234'), 
            'Password must contain uppercase letter');
      });

      test('should return error for password without lowercase', () {
        expect(Validators.validatePassword('TEST1234'), 
            'Password must contain lowercase letter');
      });

      test('should return error for password without number', () {
        expect(Validators.validatePassword('TestTest'), 
            'Password must contain a number');
      });

      test('should return error for empty password', () {
        expect(Validators.validatePassword(''), 'Password is required');
        expect(Validators.validatePassword(null), 'Password is required');
      });
    });

    group('Confirm Password Validation', () {
      test('should return null when passwords match', () {
        expect(Validators.validateConfirmPassword('Test1234', 'Test1234'), null);
      });

      test('should return error when passwords do not match', () {
        expect(Validators.validateConfirmPassword('Test1234', 'Different123'), 
            'Passwords do not match');
      });

      test('should return error for empty confirm password', () {
        expect(Validators.validateConfirmPassword('', 'Test1234'), 
            'Please confirm your password');
      });
    });

    group('Name Validation', () {
      test('should return null for valid name', () {
        expect(Validators.validateName('John Doe'), null);
        expect(Validators.validateName('Mary Jane Watson'), null);
        expect(Validators.validateName('Ali'), null);
      });

      test('should return error for single character name', () {
        expect(Validators.validateName('A'), 
            'Name must be at least 2 characters');
      });

      test('should return error for name with numbers', () {
        expect(Validators.validateName('John123'), 
            'Name can only contain letters');
      });

      test('should return error for name with special characters', () {
        expect(Validators.validateName('John@Doe'), 
            'Name can only contain letters');
      });

      test('should return error for empty name', () {
        expect(Validators.validateName(''), 'Name is required');
        expect(Validators.validateName(null), 'Name is required');
      });
    });

    group('Phone Validation', () {
      test('should return null for valid phone', () {
        expect(Validators.validatePhone('1234567890'), null);
        expect(Validators.validatePhone('9876543210'), null);
        expect(Validators.validatePhone('+1 (555) 123-4567'), null);
      });

      test('should return error for short phone number', () {
        expect(Validators.validatePhone('12345'), 
            'Please enter a valid phone number');
      });

      test('should return error for empty phone', () {
        expect(Validators.validatePhone(''), 'Phone number is required');
        expect(Validators.validatePhone(null), 'Phone number is required');
      });
    });

    group('OTP Validation', () {
      test('should return null for valid OTP', () {
        expect(Validators.validateOTP('123456'), null);
        expect(Validators.validateOTP('000000'), null);
      });

      test('should return error for short OTP', () {
        expect(Validators.validateOTP('12345'), 'OTP must be 6 digits');
      });

      test('should return error for long OTP', () {
        expect(Validators.validateOTP('1234567'), 'OTP must be 6 digits');
      });

      test('should return error for OTP with letters', () {
        expect(Validators.validateOTP('12A456'), 
            'OTP must contain only numbers');
      });

      test('should return error for empty OTP', () {
        expect(Validators.validateOTP(''), 'OTP is required');
        expect(Validators.validateOTP(null), 'OTP is required');
      });
    });

    group('Required Field Validation', () {
      test('should return null for non-empty value', () {
        expect(Validators.validateRequired('test', 'Field'), null);
      });

      test('should return error for empty value', () {
        expect(Validators.validateRequired('', 'Username'), 
            'Username is required');
        expect(Validators.validateRequired(null, 'Email'), 
            'Email is required');
      });
    });
  });
}
