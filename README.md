# 🛍️ Flutter E-commerce App

A complete, modern e-commerce mobile application built with Flutter featuring authentication, product catalog, shopping cart, and user profile management.

## ✨ Features

### 🔐 Authentication
- ✅ User Login with email/password
- ✅ User Registration
- ✅ Forgot Password with email recovery
- ✅ OTP Verification
- ✅ Social Login (Google, Facebook) UI
- ✅ Form validation
- ✅ Animated Splash Screen

### 🏪 Product Catalog
- ✅ Product listing with grid/list view
- ✅ Category filtering
- ✅ Product search
- ✅ Sort by (price, rating, newest)
- ✅ Product details page
- ✅ Product reviews and ratings
- ✅ Wishlist/Favorites
- ✅ Recently viewed items
- ✅ Stock availability status

### 🛒 Shopping Cart
- ✅ Add to cart
- ✅ Remove from cart
- ✅ Update quantities
- ✅ Automatic price calculation (subtotal, tax, shipping)
- ✅ Cart badge with item count
- ✅ Persistent cart state

### 👤 User Profile
- ✅ Profile screen
- ✅ Order history (UI ready)
- ✅ Address book (UI ready)
- ✅ Payment methods (UI ready)
- ✅ Settings
- ✅ Logout

### 🎨 UI/UX
- ✅ Material Design 3
- ✅ Gradient backgrounds
- ✅ Smooth animations
- ✅ Modern color scheme
- ✅ Responsive layouts
- ✅ Empty state handling
- ✅ Loading states
- ✅ Error states

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (≥3.8.1)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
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

## 📱 How to Use

### First Launch
1. App opens with animated splash screen
2. Automatically navigates to Home Screen
3. Browse products, categories, and featured items

### Navigation
- **Home Tab**: Browse featured products, new arrivals, categories
- **Products Tab**: Full product catalog with search and filters
- **Cart Tab**: View and manage shopping cart
- **Profile Tab**: Access user profile and settings

### Shopping Flow
1. Browse products on Home or Products screen
2. Tap product card to view details
3. Add items to cart (cart badge updates)
4. Go to Cart tab to review items
5. Adjust quantities or remove items
6. View total with tax and shipping
7. Proceed to checkout (UI ready)

### Testing Authentication
- Go to Profile → Logout to access login screen
- **Login**: Use any valid email format and password (8+ chars)
- **Register**: Fill form with validation
- **OTP**: Enter any 6-digit code

## 🎨 Color Scheme

| Color | Hex | Usage |
|-------|-----|-------|
| Primary Purple | `#6C63FF` | Main brand color, buttons, links |
| Coral Pink | `#FF6584` | Secondary accents, badges |
| Amber | `#FFC107` | Ratings, special offers |
| Success Green | `#10B981` | Success states |
| Error Red | `#EF4444` | Errors, destructive actions |

## 📦 Dependencies

```yaml
provider: ^6.1.1              # State management
http: ^1.2.0                  # API calls (ready)
shared_preferences: ^2.2.2    # Local storage (ready)
pin_code_fields: ^8.0.1       # OTP input
flutter_svg: ^2.0.9           # SVG support
email_validator: ^2.1.17      # Email validation
font_awesome_flutter: ^10.6.0 # Icons
```

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/         # Colors, strings, config
│   ├── routes/           # Navigation
│   ├── utils/            # Validators, helpers
│   └── widgets/          # Reusable widgets
├── features/
│   ├── auth/             # Authentication
│   ├── cart/             # Shopping cart
│   ├── home/             # Home screen
│   ├── navigation/       # Bottom navigation
│   ├── products/         # Product catalog
│   ├── profile/          # User profile
│   └── splash/           # Splash screen
└── main.dart
```

## 🧪 Testing

Run unit tests:
```bash
flutter test
```

Current test coverage:
- ✅ Validators (27 tests passing)

## 📸 Screenshots

The app features:
- ✨ Animated splash screen
- 🏠 Modern home screen with categories
- 📱 Product listing with search and filters
- 🛍️ Shopping cart with calculations
- 👤 User profile management
- 🔐 Beautiful authentication screens

## 🔜 Planned Features

- [ ] Product image carousel
- [ ] Advanced filtering
- [ ] Payment gateway integration
- [ ] Order tracking
- [ ] Push notifications
- [ ] Dark mode
- [ ] Multi-language support
- [ ] Product comparisons
- [ ] Guest checkout

## 🛠️ Built With

- **Flutter** - UI framework
- **Provider** - State management
- **Material Design 3** - Design system

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ using Flutter

---

**Note**: This is a UI implementation. Backend API integration is ready to be implemented using the prepared models and providers.
