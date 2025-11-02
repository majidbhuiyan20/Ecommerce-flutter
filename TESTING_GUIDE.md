# Testing Guide for Flutter Ecommerce App

## 🧪 Testing Strategy

This document outlines the testing approach for the authentication module of the ecommerce app.

## 📋 Test Coverage

### Unit Tests
- Validators
- Providers
- Utilities
- Models

### Widget Tests
- Individual widgets
- Screen widgets
- Custom components

### Integration Tests
- Complete user flows
- Navigation
- State management

## 🎯 Testing Checklist

### Authentication Flow Tests

#### ✅ Login Screen
- [ ] Email validation (valid/invalid formats)
- [ ] Password validation (empty, too short)
- [ ] Remember me checkbox functionality
- [ ] Navigation to register screen
- [ ] Navigation to forgot password
- [ ] Social login button taps
- [ ] Loading state during login
- [ ] Success/error message display

#### ✅ Registration Screen
- [ ] Full name validation
- [ ] Email validation
- [ ] Phone number validation
- [ ] Password strength validation
- [ ] Confirm password matching
- [ ] Terms checkbox requirement
- [ ] Navigation to OTP screen on success
- [ ] Social registration buttons
- [ ] Loading states

#### ✅ Forgot Password Screen
- [ ] Email validation
- [ ] Send reset link functionality
- [ ] Success screen display
- [ ] Resend email option
- [ ] Navigation back to login

#### ✅ OTP Verification Screen
- [ ] OTP input (6 digits)
- [ ] Auto-verify on completion
- [ ] Resend OTP functionality
- [ ] Timer countdown
- [ ] Invalid OTP handling
- [ ] Navigation on success

## 📝 Unit Test Examples

### Testing Validators

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_flutter/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('Email Validation', () {
      test('should return null for valid email', () {
        expect(Validators.validateEmail('test@example.com'), null);
      });

      test('should return error for invalid email', () {
        expect(Validators.validateEmail('invalid'), isNotNull);
      });

      test('should return error for empty email', () {
        expect(Validators.validateEmail(''), 'Email is required');
      });

      test('should return error for email without @', () {
        expect(Validators.validateEmail('testexample.com'), isNotNull);
      });
    });

    group('Password Validation', () {
      test('should return null for valid password', () {
        expect(Validators.validatePassword('Test1234'), null);
      });

      test('should return error for short password', () {
        expect(Validators.validatePassword('Test1'), isNotNull);
      });

      test('should return error for password without uppercase', () {
        expect(Validators.validatePassword('test1234'), isNotNull);
      });

      test('should return error for password without number', () {
        expect(Validators.validatePassword('TestTest'), isNotNull);
      });
    });

    group('Phone Validation', () {
      test('should return null for valid phone', () {
        expect(Validators.validatePhone('1234567890'), null);
      });

      test('should return error for short phone', () {
        expect(Validators.validatePhone('12345'), isNotNull);
      });
    });
  });
}
```

### Testing Auth Provider

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_flutter/features/auth/providers/auth_provider.dart';

void main() {
  group('AuthProvider', () {
    late AuthProvider authProvider;

    setUp(() {
      authProvider = AuthProvider();
    });

    test('initial state should be unauthenticated', () {
      expect(authProvider.isAuthenticated, false);
      expect(authProvider.isLoading, false);
    });

    test('login should update authentication state', () async {
      await authProvider.login('test@example.com', 'Password123');
      
      expect(authProvider.isAuthenticated, true);
      expect(authProvider.userEmail, 'test@example.com');
      expect(authProvider.isLoading, false);
    });

    test('logout should clear authentication state', () async {
      await authProvider.login('test@example.com', 'Password123');
      await authProvider.logout();
      
      expect(authProvider.isAuthenticated, false);
      expect(authProvider.userId, null);
      expect(authProvider.userEmail, null);
    });
  });
}
```

## 🎨 Widget Test Examples

### Testing Custom Button

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_flutter/core/widgets/custom_button.dart';

void main() {
  group('CustomButton', () {
    testWidgets('should display text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Login',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('should call onPressed when tapped', (tester) async {
      bool wasPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Login',
              onPressed: () => wasPressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(CustomButton));
      expect(wasPressed, true);
    });

    testWidgets('should show loading indicator when isLoading is true', 
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              text: 'Login',
              onPressed: () {},
              isLoading: true,
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Login'), findsNothing);
    });
  });
}
```

### Testing Login Screen

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_flutter/features/auth/screens/login_screen.dart';
import 'package:ecommerce_flutter/features/auth/providers/auth_provider.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('should display all required fields', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider(
            create: (_) => AuthProvider(),
            child: const LoginScreen(),
          ),
        ),
      );

      expect(find.text('Welcome Back!'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('should show error for invalid email', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider(
            create: (_) => AuthProvider(),
            child: const LoginScreen(),
          ),
        ),
      );

      // Enter invalid email
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter your email'),
        'invalid',
      );
      
      // Tap login button
      await tester.tap(find.text('Login'));
      await tester.pump();

      // Should show validation error
      expect(find.text('Please enter a valid email'), findsOneWidget);
    });
  });
}
```

## 🔧 Integration Test Examples

### Testing Complete Login Flow

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ecommerce_flutter/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Login Flow Integration Test', () {
    testWidgets('complete login flow', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Wait for splash screen
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Should be on login screen
      expect(find.text('Welcome Back!'), findsOneWidget);

      // Enter credentials
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter your email'),
        'test@example.com',
      );
      
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter your password'),
        'Password123',
      );

      // Tap login
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      // Should show success message or navigate to home
      // Add your assertions here based on your implementation
    });
  });
}
```

## 🚀 Running Tests

### Run All Tests
```bash
flutter test
```

### Run Specific Test File
```bash
flutter test test/validators_test.dart
```

### Run Tests with Coverage
```bash
flutter test --coverage
```

### View Coverage Report
```bash
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Run Integration Tests
```bash
flutter test integration_test/
```

## 📊 Coverage Goals

- **Unit Tests**: 80%+ coverage
- **Widget Tests**: 70%+ coverage
- **Integration Tests**: Key user flows

## 🎯 Testing Best Practices

1. **Arrange-Act-Assert**: Structure tests clearly
2. **One Assertion per Test**: Test one thing at a time
3. **Descriptive Names**: Use clear test names
4. **Independent Tests**: Tests shouldn't depend on each other
5. **Fast Tests**: Keep tests quick to run
6. **Mock External Dependencies**: Don't rely on network or storage

## 📝 Test Maintenance

- Update tests when features change
- Remove obsolete tests
- Refactor tests for readability
- Keep test utilities DRY

## 🔍 Debugging Tests

```bash
# Run single test
flutter test test/validators_test.dart --name "should return null for valid email"

# Run with verbose output
flutter test --verbose

# Run with specific platform
flutter test --platform chrome
```

## 📚 Additional Resources

- [Flutter Testing Documentation](https://flutter.dev/docs/testing)
- [Widget Testing](https://flutter.dev/docs/cookbook/testing/widget/introduction)
- [Integration Testing](https://flutter.dev/docs/testing/integration-tests)
- [Mockito Package](https://pub.dev/packages/mockito)

---

Remember: Good tests are an investment in code quality and maintainability!
