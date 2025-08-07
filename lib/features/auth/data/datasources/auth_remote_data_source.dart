import 'package:dio/dio.dart';
import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/errors/exceptions.dart';
import 'package:flutter_template/core/network/network_client.dart';
import 'package:flutter_template/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String username, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final NetworkClient networkClient;

  AuthRemoteDataSourceImpl(this.networkClient);

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await networkClient.post(
        AppConstants.loginEndpoint,
        body: {
          'email': email,
          'password': password,
        },
      );
      print('🔐 Login response: ${response.data}');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else {
        final message = _extractMessage(response.data) ?? 'Login failed';
        throw ServerException(message);
      }
    } on DioException catch (e) {
      final message = _extractMessage(e.response?.data) ?? 'Login failed (Dio)';
      throw ServerException(message);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Unexpected error: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> register(
      String username, String email, String password) async {
    try {
      final response = await networkClient.post(
        AppConstants.registerEndpoint,
        body: {
          'username': username,
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else {
        final message = _extractMessage(response.data) ?? 'Registration failed';
        throw ServerException(message);
      }
    } on DioException catch (e) {
      final message =
          _extractMessage(e.response?.data) ?? 'Registration failed (Dio)';
      throw ServerException(message);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Unexpected error: ${e.toString()}');
    }
  }

  /// Tries to extract a message string from the response body.
  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) {
        return data['message'].toString();
      } else if (data.containsKey('error')) {
        return data['error'].toString();
      }
    }
    return null;
  }
}
