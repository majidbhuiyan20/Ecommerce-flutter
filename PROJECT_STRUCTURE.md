# Flutter Ecommerce - Project Structure Guide

## 📁 Complete File Structure

```
ecommerce_flutter/
│
├── lib/
│   ├── main.dart                                    # App entry point
│   │
│   ├── core/                                        # Core app functionality
│   │   ├── constants/
│   │   │   ├── app_colors.dart                     # Color palette
│   │   │   └── app_strings.dart                    # UI text strings
│   │   │
│   │   ├── routes/
│   │   │   └── app_routes.dart                     # Route configuration
│   │   │
│   │   ├── utils/
│   │   │   └── validators.dart                     # Form validators
│   │   │
│   │   └── widgets/                                # Reusable widgets
│   │       ├── custom_button.dart
│   │       ├── custom_text_field.dart
│   │       ├── loading_overlay.dart
│   │       └── social_login_button.dart
│   │
│   └── features/                                   # Feature modules
│       ├── auth/                                   # Authentication feature
│       │   ├── providers/
│       │   │   └── auth_provider.dart
│       │   └── screens/
│       │       ├── login_screen.dart
│       │       ├── register_screen.dart
│       │       ├── forgot_password_screen.dart
│       │       └── otp_verification_screen.dart
│       │
│       └── splash/                                 # Splash feature
│           └── screens/
│               └── splash_screen.dart
│
├── pubspec.yaml                                    # Dependencies
├── README.md                                       # Project README
└── AUTH_README.md                                  # Auth documentation

```

## 🎯 Architecture Overview

### Clean Architecture Principles

1. **Separation of Concerns**
   - Each layer has a specific responsibility
   - Features are isolated and modular
   - Core utilities are centralized

2. **Dependency Rule**
   - Inner layers don't depend on outer layers
   - Core utilities can be used by any feature
   - Features are independent of each other

3. **Scalability**
   - Easy to add new features
   - Simple to modify existing features
   - Minimal impact when changing code

## 📦 Layer Descriptions

### 1. Core Layer (`/lib/core/`)

#### Constants (`/constants/`)
- **app_colors.dart**: Centralized color definitions
  - Primary, secondary, accent colors
  - Gradients
  - Status colors
  - Text colors
  - Background colors

- **app_strings.dart**: All UI text
  - Screen titles
  - Button labels
  - Validation messages
  - Error messages
  - Success messages

#### Routes (`/routes/`)
- **app_routes.dart**: Navigation configuration
  - Route names as constants
  - Route generation logic
  - Custom page transitions

#### Utils (`/utils/`)
- **validators.dart**: Form validation
  - Email validation
  - Password validation
  - Phone validation
  - Name validation
  - OTP validation

#### Widgets (`/widgets/`)
Reusable UI components:
- **custom_button.dart**: Gradient/outlined buttons
- **custom_text_field.dart**: Styled text inputs
- **loading_overlay.dart**: Loading state indicator
- **social_login_button.dart**: Social media buttons

### 2. Features Layer (`/lib/features/`)

Each feature is self-contained with:
- Screens (UI)
- Providers (State Management)
- Models (Data structures)
- Services (Business logic)

#### Auth Feature (`/auth/`)
Complete authentication module:
- Login
- Registration
- Forgot Password
- OTP Verification

#### Splash Feature (`/splash/`)
App introduction screen with animations

## 🎨 Design Patterns Used

### 1. Provider Pattern
```dart
// State management
ChangeNotifierProvider(
  create: (_) => AuthProvider(),
)
```

### 2. Repository Pattern (Ready to implement)
```dart
// Separate data sources from business logic
class AuthRepository {
  final AuthApiService apiService;
  final AuthLocalService localService;
}
```

### 3. Singleton Pattern
```dart
// For constants and utilities
class AppColors {
  AppColors._(); // Private constructor
}
```

## 🔄 Data Flow

```
User Action
    ↓
Screen (UI)
    ↓
Provider (State Management)
    ↓
Service (Business Logic) ← [To be implemented]
    ↓
Repository (Data Source) ← [To be implemented]
    ↓
API / Local Storage ← [To be implemented]
```

## 🚀 Adding New Features

### Step 1: Create Feature Folder
```
lib/features/your_feature/
├── providers/
├── screens/
├── widgets/
├── models/
└── services/
```

### Step 2: Create Screens
```dart
class YourScreen extends StatefulWidget {
  const YourScreen({super.key});
  
  @override
  State<YourScreen> createState() => _YourScreenState();
}
```

### Step 3: Add Routes
```dart
// In app_routes.dart
static const String yourRoute = '/your-route';

case yourRoute:
  return MaterialPageRoute(builder: (_) => const YourScreen());
```

### Step 4: Create Provider (if needed)
```dart
class YourProvider extends ChangeNotifier {
  // State and methods
}
```

### Step 5: Register Provider
```dart
// In main.dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => YourProvider()),
  ],
)
```

## 📱 Screen Flow Diagram

```
Splash Screen
    ↓
Login Screen ←→ Register Screen
    ↓                ↓
Home Screen    OTP Verification
    ↑                ↓
    └────────────────┘
    
Forgot Password
    ↓
Email Sent
    ↓
Login Screen
```

## 🎨 Widget Hierarchy Example

```
LoginScreen
├── Scaffold
│   └── SafeArea
│       └── SingleChildScrollView
│           └── Form
│               ├── Header (Icon + Text)
│               ├── CustomTextField (Email)
│               ├── CustomTextField (Password)
│               ├── Checkbox (Remember Me)
│               ├── CustomButton (Login)
│               ├── Divider
│               ├── SocialLoginButton (Google)
│               ├── SocialLoginButton (Facebook)
│               └── TextButton (Sign Up)
```

## 🔐 State Management Pattern

### Provider Usage Example

```dart
// In Screen
final authProvider = Provider.of<AuthProvider>(context);

// Or with Consumer
Consumer<AuthProvider>(
  builder: (context, auth, child) {
    return Text(auth.userName ?? '');
  },
)

// Or with selector for performance
Selector<AuthProvider, bool>(
  selector: (_, auth) => auth.isLoading,
  builder: (_, isLoading, __) {
    return LoadingIndicator(isLoading: isLoading);
  },
)
```

## 📝 Naming Conventions

### Files
- Snake case: `login_screen.dart`
- Descriptive names: `custom_text_field.dart`

### Classes
- Pascal case: `LoginScreen`
- Widget suffix for widgets: `CustomButton`
- Provider suffix for providers: `AuthProvider`

### Variables
- Camel case: `emailController`
- Descriptive: `isLoading`, `userName`

### Constants
- Camel case with const: `const Color primary`
- Static const for class constants

### Private Members
- Underscore prefix: `_handleLogin()`
- Private controllers: `_emailController`

## 🎯 Best Practices Implemented

1. **Single Responsibility**: Each class has one job
2. **DRY (Don't Repeat Yourself)**: Reusable components
3. **Composition over Inheritance**: Widget composition
4. **Type Safety**: Strong typing everywhere
5. **Null Safety**: Proper null handling
6. **Immutability**: Const constructors where possible
7. **Documentation**: Comments for complex logic
8. **Error Handling**: Try-catch blocks in async operations

## 🔧 Configuration Files

### pubspec.yaml
```yaml
dependencies:
  provider: ^6.1.1              # State management
  http: ^1.2.0                  # API calls
  shared_preferences: ^2.2.2    # Local storage
  pin_code_fields: ^8.0.1       # OTP input
  email_validator: ^2.1.17      # Email validation
```

## 📊 Current Implementation Status

✅ Completed:
- Clean architecture setup
- Authentication screens (Login, Register, Forgot Password, OTP)
- Reusable widgets
- Color scheme and styling
- Form validation
- State management structure
- Navigation and routing
- Splash screen

🚧 To Be Implemented:
- Backend API integration
- Local storage (SharedPreferences)
- Token management
- Error handling services
- Network service layer
- Models and entities
- Repository pattern
- Unit tests
- Integration tests
- API documentation

## 🎓 Learning Resources

To understand this architecture better:
1. Flutter Clean Architecture
2. Provider State Management
3. Repository Pattern
4. SOLID Principles
5. Flutter Best Practices

---

This structure provides a solid foundation for scaling your ecommerce app!
