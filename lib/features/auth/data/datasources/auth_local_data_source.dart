import 'dart:convert';
import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/errors/exceptions.dart';
import 'package:flutter_template/core/storage/local_storage.dart';
import 'package:flutter_template/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> cacheUser(UserModel user);
  Future<UserModel> getLastUser();
  Future<void> clearCache();
  Future<String?> getToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage
      secureStorage; // Changed from localStorage to secureStorage

  AuthLocalDataSourceImpl(this.secureStorage);
  @override
  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await secureStorage.save(AppConstants.accessTokenKey, accessToken);
    await secureStorage.save(AppConstants.refreshTokenKey, refreshToken);
  }

  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.get(AppConstants.accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.get(AppConstants.refreshTokenKey);
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await secureStorage.save(AppConstants.userKey, userJson);

      if (user.token != null) {
        await secureStorage.save(AppConstants.tokenKey, user.token!);
      }
    } catch (e) {
      throw CacheException('Failed to cache user: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> getLastUser() async {
    try {
      final userJson = await secureStorage.get(AppConstants.userKey);
      if (userJson == null) {
        throw CacheException('No user found in secure storage');
      }
      return UserModel.fromJson(jsonDecode(userJson));
    } catch (e) {
      throw CacheException(
          'Failed to get user from secure storage: ${e.toString()}');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await secureStorage.delete(AppConstants.userKey);
      await secureStorage.delete(AppConstants.tokenKey);
    } catch (e) {
      throw CacheException('Failed to clear secure storage: ${e.toString()}');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return await secureStorage.get(AppConstants.tokenKey);
    } catch (e) {
      throw CacheException(
          'Failed to get token from secure storage: ${e.toString()}');
    }
  }
}
