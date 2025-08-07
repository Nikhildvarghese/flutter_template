class AppConstants {
  static const String appName = 'CleanArchTemplate';

  // API
  static const String baseUrl =
      "https://api.escuelajs.co/api/v1"; // Replace with your API URL
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String productsEndpoint = '/products';

  // Storage
  static const String accessTokenKey = 'secure_access_token';
  static const String refreshTokenKey = 'secure_refresh_token';
  static const String tokenKey = 'secure_auth_token';
  static const String userKey = 'secure_user_data';
  static const String themeKey = 'theme_mode';

  // Validation
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String usernameRegex = r'^[a-zA-Z0-9_]{3,20}$';
  static const String passwordRegex = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$';
}
