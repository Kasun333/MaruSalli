import 'dart:convert';
import 'package:hive/hive.dart';
import '../../../../../core/constants/storage_keys.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../models/user_model.dart';

abstract interface class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<String?> getToken();
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearAll();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box _box;
  const AuthLocalDataSourceImpl(this._box);

  @override
  Future<void> cacheToken(String token) async {
    try {
      await _box.put(StorageKeys.accessToken, token);
    } catch (e) {
      throw CacheException(message: 'Failed to cache token: $e');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return _box.get(StorageKeys.accessToken) as String?;
    } catch (e) {
      throw CacheException(message: 'Failed to read token: $e');
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await _box.put(StorageKeys.cachedUser, jsonEncode(user.toJson()));
    } catch (e) {
      throw CacheException(message: 'Failed to cache user: $e');
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final raw = _box.get(StorageKeys.cachedUser) as String?;
      if (raw == null) return null;
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (e) {
      throw CacheException(message: 'Failed to read cached user: $e');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await _box.deleteAll([StorageKeys.accessToken, StorageKeys.cachedUser]);
    } catch (e) {
      throw CacheException(message: 'Failed to clear auth cache: $e');
    }
  }
}
