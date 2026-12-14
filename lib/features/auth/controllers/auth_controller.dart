import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/app/network/dio_client.dart';
import 'package:learning/app/storage/token_storage.dart';
import 'package:learning/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:learning/features/auth/data/repositories/auth_repository.dart';
import 'package:learning/features/auth/domain/auth_state.dart';
import 'package:learning/features/auth/domain/models/user.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage();
});

final dioClientProvider = Provider<DioClient>((ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);

  return DioClient(
    tokenStorage: tokenStorage,
    onSessionExpired: () async {
      ref.read(authControllerProvider.notifier).handleSessionExpired();
    },
  );
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRemoteDataSource(dio: dioClient.dio);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
});

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);
final currentUserProvider = Provider<User?>((ref) {
  final state = ref.watch(authControllerProvider);

  if (state is Authenticated) {
    return state.user;
  }

  return null;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider) != null;
});
class AuthController extends Notifier<AuthState> {
  bool _hasInitialized = false;

  AuthRepository get _authRepository => ref.read(authRepositoryProvider);

  @override
  AuthState build() {
    if (!_hasInitialized) {
      _hasInitialized = true;
      Future.microtask(restoreSession);
    }
    return const AuthChecking();
  }

  Future<void> restoreSession() async {
    try {
      final user = await _authRepository.restoreSession();
      if (user != null) {
        state = Authenticated(user);
      } else {
        state = const Unauthenticated();
      }
    } catch (_) {
      state = const Unauthenticated();
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    final user = await _authRepository.login(
      email: email,
      password: password,
    );
    state = Authenticated(user);
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await _authRepository.register(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  Future<void> logout() async {
    await _authRepository.logout();
    state = const Unauthenticated();
  }

  void handleSessionExpired() {
    state = const Unauthenticated();
  }
}

