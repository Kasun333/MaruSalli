/// All API base URLs and endpoint paths.
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.marusalli.com/v1';

  // Auth
  static const String loginEndpoint    = '/auth/login';
  static const String logoutEndpoint   = '/auth/logout';
  static const String refreshEndpoint  = '/auth/refresh';

  // Profile
  static const String profileEndpoint  = '/user/profile';

  // Cards (Home)
  static const String cardsEndpoint    = '/cards';
}
