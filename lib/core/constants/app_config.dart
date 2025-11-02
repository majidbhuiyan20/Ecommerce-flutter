/// App configuration constants
class AppConfig {
  AppConfig._(); // Private constructor to prevent instantiation

  // API Configuration
  static const String baseUrl = 'https://api.yourdomain.com'; // Replace with your API URL
  static const String apiVersion = 'v1';
  static const String apiEndpoint = '$baseUrl/api/$apiVersion';
  
  // API Endpoints
  static const String loginEndpoint = '$apiEndpoint/auth/login';
  static const String registerEndpoint = '$apiEndpoint/auth/register';
  static const String forgotPasswordEndpoint = '$apiEndpoint/auth/forgot-password';
  static const String verifyOTPEndpoint = '$apiEndpoint/auth/verify-otp';
  static const String resendOTPEndpoint = '$apiEndpoint/auth/resend-otp';
  
  // App Configuration
  static const int otpLength = 6;
  static const int otpResendTimeout = 60; // seconds
  static const int passwordMinLength = 8;
  static const int phoneMinLength = 10;
  
  // SharedPreferences Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyUserName = 'user_name';
  static const String keyRememberMe = 'remember_me';
  static const String keyIsFirstTime = 'is_first_time';
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Pagination
  static const int itemsPerPage = 20;
  
  // Social Login (Add your keys here)
  static const String googleClientId = 'YOUR_GOOGLE_CLIENT_ID';
  static const String facebookAppId = 'YOUR_FACEBOOK_APP_ID';
  
  // Feature Flags
  static const bool enableGoogleLogin = true;
  static const bool enableFacebookLogin = true;
  static const bool enableAppleLogin = true;
  static const bool enableBiometricAuth = false;
  
  // Environment
  static const bool isProduction = false;
  static const bool enableLogging = true;
}
