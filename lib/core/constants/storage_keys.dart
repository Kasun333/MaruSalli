/// Hive box names and key constants for local storage.
class StorageKeys {
  StorageKeys._();

  // Box names
  static const String authBox    = 'auth';
  static const String cacheBox   = 'cache';

  // Keys
  static const String accessToken  = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String cachedUser   = 'cached_user';
}
