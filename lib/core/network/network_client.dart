import 'package:dio/dio.dart';
import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/errors/exceptions.dart';
import 'package:flutter_template/core/storage/local_storage.dart';

class NetworkClient {
  final Dio _dio;
  final LocalStorage _localStorage;
  bool _isRefreshing = false;

  NetworkClient({required LocalStorage localStorage})
      : _localStorage = localStorage,
        _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: _addAccessToken,
      onError: _handleTokenRefresh,
    ));
  }

  Future<void> _addAccessToken(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _localStorage.get(AppConstants.accessTokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  Future<void> _handleTokenRefresh(
      DioException error, ErrorInterceptorHandler handler) async {
    if (error.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;
      try {
        final newToken = await _refreshToken();
        error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
        final response = await _dio.fetch(error.requestOptions);
        handler.resolve(response);
      } catch (e) {
        handler.reject(error);
      } finally {
        _isRefreshing = false;
      }
    } else {
      handler.next(error);
    }
  }

  Future<String?> _refreshToken() async {
    try {
      final refreshToken =
          await _localStorage.get(AppConstants.refreshTokenKey);
      if (refreshToken == null) return null;

      final response = await _dio.post(
        AppConstants.refreshTokenEndpoint,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];

        await _localStorage.save(AppConstants.accessTokenKey, newAccessToken);
        await _localStorage.save(AppConstants.refreshTokenKey, newRefreshToken);

        return newAccessToken;
      }
    } catch (e) {
      // Clear tokens if refresh fails
      await _localStorage.delete(AppConstants.accessTokenKey);
      await _localStorage.delete(AppConstants.refreshTokenKey);
    }
    return null;
  }

  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } catch (e) {
      if (e is DioException) {
        throw ServerException(getFriendlyErrorMessage(e));
      } else {
        throw ServerException(e.toString());
      }
    }
  }

  Future<Response> post(String path, {dynamic body}) async {
    try {
      return await _dio.post(path, data: body);
    } catch (e) {
      if (e is DioException) {
        throw ServerException(getFriendlyErrorMessage(e));
      } else {
        throw ServerException(e.toString());
      }
    }
  }

  Future<Response> put(String path, {dynamic body}) async {
    try {
      return await _dio.put(path, data: body);
    } catch (e) {
      if (e is DioException) {
        throw ServerException(getFriendlyErrorMessage(e));
      } else {
        throw ServerException(e.toString());
      }
    }
  }

  Future<Response> delete(String path, {dynamic body}) async {
    try {
      return await _dio.delete(path, data: body);
    } catch (e) {
      if (e is DioException) {
        throw ServerException(getFriendlyErrorMessage(e));
      } else {
        throw ServerException(e.toString());
      }
    }
  }

  String getFriendlyErrorMessage(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return 'Connection timed out. Please try again.';
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return 'Server is taking too long to respond.';
    } else if (e.type == DioExceptionType.badResponse) {
      return e.response?.data['message'] ?? 'Something went wrong.';
    } else if (e.type == DioExceptionType.unknown) {
      return 'Unexpected error. Please check your internet.';
    }
    return e.message ?? 'Unexpected error';
  }
}
