import 'package:dio/dio.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({
    required this.dio,
  });

  // Login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post('/auth/login',
        data: FormData.fromMap({
          'username': email,
          'password': password,
        }));

    return Map<String, dynamic>.from(response.data);
  }

  // Register
  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      '/auth/register',
      data: {
        'full_name': fullName,
        'email': email,
        'password': password,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }

  // Fetch authenticated user
  Future<Map<String, dynamic>> fetchMe() async {
    final response = await dio.get('/users/me'); 
    return Map<String, dynamic>.from(response.data);
  }

  // Logout
  Future<void> logout() async {
    await dio.post('/auth/logout');
  }
}
