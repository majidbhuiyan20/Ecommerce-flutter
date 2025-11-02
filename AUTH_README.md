# Flutter Ecommerce App - Authentication Module

A modern, beautiful, and feature-rich authentication system for Flutter ecommerce applications with clean architecture and reusable components.

## 🎨 Features

### Authentication Flow
- ✅ **Login Screen** - Email/password authentication with social login options
- ✅ **Registration Screen** - Complete user registration with validation
- ✅ **Forgot Password** - Password recovery via email
- ✅ **OTP Verification** - 6-digit PIN code verification with auto-detect
- ✅ **Splash Screen** - Animated app introduction

### UI/UX Highlights
- 🎨 **Eye-catching Design** - Modern purple gradient theme with professional color scheme
- 📱 **Responsive Layout** - Adapts to different screen sizes
- ✨ **Smooth Animations** - Fade, slide, and scale transitions
- 🎯 **User-friendly** - Clear feedback and intuitive navigation
- 🔒 **Secure** - Password visibility toggle and input validation

### Architecture
- 🏗️ **Clean Architecture** - Separation of concerns with features, core, and widgets
- 🔄 **State Management** - Provider pattern for reactive state updates
- 📦 **Reusable Components** - Custom widgets for consistency
- 🎯 **Type-safe** - Strongly typed validators and models
- 📝 **Centralized Strings** - Easy localization support

## 📂 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart          # Centralized color definitions
│   │   └── app_strings.dart         # Centralized text strings
│   ├── routes/
│   │   └── app_routes.dart          # Navigation configuration
│   ├── utils/
│   │   └── validators.dart          # Form validation utilities
│   └── widgets/
│       ├── custom_button.dart       # Reusable button widget
│       ├── custom_text_field.dart   # Reusable input field
│       ├── loading_overlay.dart     # Loading state overlay
│       └── social_login_button.dart # Social media login buttons
├── features/
│   ├── auth/
│   │   ├── providers/
│   │   │   └── auth_provider.dart   # Authentication state management
│   │   └── screens/
│   │       ├── login_screen.dart
│   │       ├── register_screen.dart
│   │       ├── forgot_password_screen.dart
│   │       └── otp_verification_screen.dart
│   └── splash/
│       └── screens/
│           └── splash_screen.dart
└── main.dart                        # App entry point
```

## 🎨 Color Scheme

The app uses a carefully selected color palette optimized for ecommerce:

### Primary Colors
- **Primary Purple**: `#6C63FF` - Main brand color
- **Primary Dark**: `#5548E0` - Darker shade for depth
- **Primary Light**: `#8F87FF` - Lighter accent

### Secondary Colors
- **Coral Pink**: `#FF6584` - Secondary accent
- **Amber**: `#FFC107` - Special offers/promotions

### Status Colors
- **Success**: `#10B981` - Success states
- **Error**: `#EF4444` - Error messages
- **Warning**: `#F59E0B` - Warnings
- **Info**: `#3B82F6` - Information

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
```bash
cd ecommerce_flutter
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  provider: ^6.1.1              # State management
  http: ^1.2.0                  # API calls
  shared_preferences: ^2.2.2    # Local storage
  pin_code_fields: ^8.0.1       # OTP input
  flutter_svg: ^2.0.9           # SVG support
  email_validator: ^2.1.17      # Email validation
  font_awesome_flutter: ^10.6.0 # Icon library
```

## 🔧 Customization

### Changing Colors
Edit `lib/core/constants/app_colors.dart`:
```dart
static const Color primary = Color(0xFF6C63FF);  // Change this
static const Color secondary = Color(0xFFFF6584); // And this
```

### Modifying Strings
Edit `lib/core/constants/app_strings.dart`:
```dart
static const String appName = 'ShopHub';  // Your app name
static const String appTagline = 'Your tagline';
```

### Adding New Routes
1. Add route name in `lib/core/routes/app_routes.dart`
2. Create your screen widget
3. Add case in `generateRoute()` method

## 🎯 Key Components

### Custom Button
```dart
CustomButton(
  text: 'Login',
  onPressed: () => handleLogin(),
  isLoading: isLoading,
  gradient: AppColors.primaryGradient,
)
```

### Custom TextField
```dart
CustomTextField(
  controller: emailController,
  label: 'Email',
  hint: 'Enter your email',
  validator: Validators.validateEmail,
  prefixIcon: Icon(Icons.email_outlined),
)
```

### Form Validation
```dart
// Email validation
Validators.validateEmail(value)

// Password validation (8+ chars, uppercase, lowercase, number)
Validators.validatePassword(value)

// Phone validation
Validators.validatePhone(value)

// Name validation
Validators.validateName(value)
```

## 🔐 Authentication Flow

1. **Splash Screen** → Shows app logo with animation
2. **Login Screen** → User enters credentials
   - Email/Password login
   - Social login (Google, Facebook)
   - Navigate to Register or Forgot Password
3. **Register Screen** → New user signup
   - Full name, email, phone, password
   - Terms acceptance
   - Navigate to OTP verification
4. **OTP Verification** → Verify email/phone
   - 6-digit code input
   - Auto-verify on completion
   - Resend with timer
5. **Forgot Password** → Password recovery
   - Enter email
   - Receive reset link
   - Email sent confirmation

## 📱 Screenshots

The app features:
- Clean, modern interface
- Smooth transitions
- Gradient backgrounds
- Intuitive form inputs
- Clear error messages
- Loading states
- Success confirmations

## 🎨 Design Principles

1. **Consistency** - Unified design language across screens
2. **Clarity** - Clear labels and helpful hints
3. **Feedback** - Immediate user feedback on actions
4. **Accessibility** - Readable fonts and proper contrast
5. **Simplicity** - Minimal cognitive load

## 🧪 Testing

To test the authentication flow:
1. Any email/password combination works for demo
2. OTP accepts any 6-digit code
3. All forms have real-time validation

## 🚀 Next Steps

To integrate with a real backend:

1. **Update Auth Provider** (`lib/features/auth/providers/auth_provider.dart`)
   - Replace mock API calls with real HTTP requests
   - Add token management
   - Implement secure storage

2. **Add API Service**
   - Create `lib/core/services/api_service.dart`
   - Handle authentication endpoints
   - Manage headers and tokens

3. **Implement Local Storage**
   - Save user session
   - Remember me functionality
   - Logout cleanup

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Developer

Built with ❤️ using Flutter

---

**Note**: This is a UI implementation. Backend integration required for production use.
