import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../storage/token_storage.dart';

class DioClient {
  final TokenStorage tokenStorage;

  // Called when the user's session expires.
  final Future<void> Function()? onSessionExpired;

  late final Dio dio;

  // Prevent multiple simultaneous refresh requests.
  Future<String?>? _refreshFuture;

  DioClient({
    required this.tokenStorage,
    this.onSessionExpired,
  }) {
    final baseUrl = dotenv.env['BASE_URL'] ?? 'http://127.0.0.1:8000/api/v1/';
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Skip authentication for public endpoints.
          final isPublicEndpoint =
              options.path.contains('/login') ||
              options.path.contains('/register') ||
              options.path.contains('/refresh');

          if (isPublicEndpoint) {
            return handler.next(options);
          }

          final token = await tokenStorage.getAccessToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },

        onError: (error, handler) async {
          // Only handle unauthorized responses.
          if (error.response?.statusCode != 401) {
            return handler.next(error);
          }

          final request = error.requestOptions;

          // Prevent infinite retry loops.
          if (request.extra['retried'] == true) {
            await _expireSession();
            return handler.next(error);
          }

          try {
            final refreshToken =
                await tokenStorage.getRefreshToken();

            // No refresh token available.
            if (refreshToken == null) {
              await _expireSession();
              return handler.next(error);
            }

            // Refresh the access token.
            final newAccessToken = await _refreshAccessToken(
              refreshToken,
            );

            // Refresh failed.
            if (newAccessToken == null) {
              await _expireSession();
              return handler.next(error);
            }

            // Update the original request.
            request.headers['Authorization'] =
                'Bearer $newAccessToken';

            request.extra['retried'] = true;

            // Retry the original request.
            final response = await dio.fetch(request);

            return handler.resolve(response);
          } catch (e) {
            await _expireSession();
            return handler.next(error);
          }
        },
      ),
    );
  }

  // Refresh access token using a separate Dio instance.
  Future<String?> _refreshAccessToken(
    String refreshToken,
  ) {
    // Reuse an ongoing refresh request.
    if (_refreshFuture != null) {
      return _refreshFuture!;
    }

    final future = _performTokenRefresh(refreshToken);

    _refreshFuture = future;

    return future.whenComplete(() {
      _refreshFuture = null;
    });
  }

  Future<String?> _performTokenRefresh(
    String refreshToken,
  ) async {
    try {
      final baseUrl = dotenv.env['BASE_URL'] ?? 'http://127.0.0.1:8000/api/v1/';
      // Separate Dio instance prevents interceptor loops.
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post(
        '/auth/refresh/',
        data: {
          'refresh': refreshToken,
        },
      );

      final data = response.data;

      final newAccessToken = data['access'];

      if (newAccessToken == null) {
        return null;
      }

      // Save new tokens.
      await tokenStorage.saveTokens(
        accessToken: newAccessToken,
        refreshToken: data['refresh'] ?? refreshToken,
      );

      return newAccessToken;
    } catch (e) {
      return null;
    }
  }

  // Clear tokens and notify authentication controller.
  Future<void> _expireSession() async {
    await tokenStorage.clearTokens();

    await onSessionExpired?.call();
  }
}