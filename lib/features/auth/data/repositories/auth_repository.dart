import 'package:dio/dio.dart';

import '../../domain/models/user.dart';
import '../datasources/auth_remote_data_source.dart';

import '../../../../app/storage/token_storage.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepository({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  // LOGIN
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.login(
        email: email,
        password: password,
      );

      // Extract tokens.
      final accessToken = response['access_token'] as String;
      final refreshToken = response['refresh_token'] as String?;

      // Save tokens securely.
      await tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      try {
        // Fetch authenticated user.
        final userData = await remoteDataSource.fetchMe();
        return User.fromJson(userData);
      } catch (_) {
        // Don't keep tokens if user verification fails.
        await tokenStorage.clearTokens();
        rethrow;
      }
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('Something went wrong. Please try again.');
    }
  }

  // REGISTER
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      await remoteDataSource.register(
        fullName: fullName,
        email: email,
        password: password,
      );

      // Registration succeeds.
      // User can log in separately.
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('Registration failed. Please try again.');
    }
  }

  // RESTORE SESSION
  Future<User?> restoreSession() async {
    try {
      final accessToken = await tokenStorage.getAccessToken();

      // No saved access token.
      if (accessToken == null) {
        return null;
      }

      // Verify existing session.
      final userData = await remoteDataSource.fetchMe();

      return User.fromJson(userData);
    } on DioException catch (e) {
      // Unauthorized or invalid token.
      if (e.response?.statusCode == 401) {
        await tokenStorage.clearTokens();
        return null;
      }

      // Don't automatically log out on temporary network errors.
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('Unable to restore your session.');
    }
  }

  // LOGOUT
  Future<void> logout() async {
    try {
      // Optional backend logout.
      await remoteDataSource.logout();
    } catch (_) {
      // Continue local logout even if the server is unavailable.
    } finally {
      // Always clear local tokens.
      await tokenStorage.clearTokens();
    }
  }

  // ERROR HANDLING
  String _handleDioError(DioException e) {
    final responseData = e.response?.data;

    if (responseData is Map) {
      final detail = responseData['detail'];

      if (detail is String && detail.isNotEmpty) {
        return detail;
      }

      final message = responseData['message'];

      if (message is String && message.isNotEmpty) {
        return message;
      }
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please try again.';

      case DioExceptionType.connectionError:
        return 'Unable to connect to the server. Check your internet connection.';

      case DioExceptionType.cancel:
        return 'Request was cancelled.';

      default:
        return 'Something went wrong. Please try again.';
    }
  }
}