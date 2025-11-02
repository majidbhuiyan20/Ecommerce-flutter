/// App strings for ecommerce application
/// All UI text strings are centralized here for easy maintenance and localization
class AppStrings {
  AppStrings._(); // Private constructor to prevent instantiation

  // App Info
  static const String appName = 'ShopHub';
  static const String appTagline = 'Your Ultimate Shopping Destination';
  
  // Common
  static const String ok = 'OK';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String submit = 'Submit';
  static const String next = 'Next';
  static const String back = 'Back';
  static const String skip = 'Skip';
  static const String done = 'Done';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String retry = 'Retry';
  static const String loading = 'Loading...';
  static const String pleaseWait = 'Please wait...';
  static const String somethingWentWrong = 'Something went wrong';
  static const String tryAgain = 'Please try again';
  
  // Authentication - Login
  static const String login = 'Login';
  static const String loginTitle = 'Welcome Back!';
  static const String loginSubtitle = 'Login to continue shopping';
  static const String email = 'Email';
  static const String emailHint = 'Enter your email';
  static const String password = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String forgotPassword = 'Forgot Password?';
  static const String rememberMe = 'Remember me';
  static const String dontHaveAccount = "Don't have an account?";
  static const String signUp = 'Sign Up';
  static const String or = 'Or';
  static const String continueWith = 'Or continue with';
  static const String loginWithGoogle = 'Login with Google';
  static const String loginWithFacebook = 'Login with Facebook';
  static const String loginWithApple = 'Login with Apple';
  
  // Authentication - Registration
  static const String register = 'Register';
  static const String registerTitle = 'Create Account';
  static const String registerSubtitle = 'Sign up to get started';
  static const String fullName = 'Full Name';
  static const String fullNameHint = 'Enter your full name';
  static const String phoneNumber = 'Phone Number';
  static const String phoneNumberHint = 'Enter your phone number';
  static const String confirmPassword = 'Confirm Password';
  static const String confirmPasswordHint = 'Re-enter your password';
  static const String agreeToTerms = 'I agree to the Terms & Conditions';
  static const String termsAndConditions = 'Terms & Conditions';
  static const String privacyPolicy = 'Privacy Policy';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String createAccount = 'Create Account';
  
  // Authentication - Forgot Password
  static const String forgotPasswordTitle = 'Forgot Password?';
  static const String forgotPasswordSubtitle = 'Enter your email to reset password';
  static const String resetPassword = 'Reset Password';
  static const String resetPasswordTitle = 'Reset Password';
  static const String resetPasswordSubtitle = 'Enter your new password';
  static const String newPassword = 'New Password';
  static const String newPasswordHint = 'Enter new password';
  static const String sendResetLink = 'Send Reset Link';
  static const String resetLinkSent = 'Reset link sent to your email';
  static const String checkYourEmail = 'Check your email';
  static const String backToLogin = 'Back to Login';
  
  // Authentication - OTP Verification
  static const String otpVerification = 'OTP Verification';
  static const String otpTitle = 'Verify Your Account';
  static const String otpSubtitle = 'Enter the 6-digit code sent to';
  static const String enterOTP = 'Enter OTP';
  static const String verifyOTP = 'Verify OTP';
  static const String resendOTP = 'Resend OTP';
  static const String didntReceiveCode = "Didn't receive the code?";
  static const String otpSentTo = 'Code sent to';
  static const String resendIn = 'Resend in';
  static const String seconds = 'seconds';
  static const String otpVerified = 'OTP verified successfully';
  static const String invalidOTP = 'Invalid OTP. Please try again';
  
  // Validation Messages
  static const String fieldRequired = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String invalidPhone = 'Please enter a valid phone number';
  static const String passwordTooShort = 'Password must be at least 8 characters';
  static const String passwordMismatch = 'Passwords do not match';
  static const String invalidPassword = 'Password must contain uppercase, lowercase, number';
  static const String nameValidation = 'Please enter your full name';
  static const String agreeToTermsValidation = 'Please agree to terms and conditions';
  
  // Success Messages
  static const String loginSuccess = 'Login successful';
  static const String registrationSuccess = 'Registration successful';
  static const String passwordResetSuccess = 'Password reset successful';
  static const String profileUpdated = 'Profile updated successfully';
  
  // Error Messages
  static const String loginFailed = 'Login failed. Please check your credentials';
  static const String registrationFailed = 'Registration failed. Please try again';
  static const String emailAlreadyExists = 'Email already exists';
  static const String networkError = 'Network error. Please check your connection';
  static const String serverError = 'Server error. Please try again later';
  static const String invalidCredentials = 'Invalid email or password';
  static const String accountNotFound = 'Account not found';
  static const String weakPassword = 'Password is too weak';
  
  // Button Labels
  static const String getStarted = 'Get Started';
  static const String continueButton = 'Continue';
  static const String verify = 'Verify';
  static const String sendCode = 'Send Code';
  static const String changePassword = 'Change Password';
  
  // Hints & Tips
  static const String passwordHintText = 'At least 8 characters with uppercase, lowercase & number';
  static const String secureAccount = 'Keep your account secure';
}
