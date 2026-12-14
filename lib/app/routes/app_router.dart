import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learning/features/auth/controllers/auth_controller.dart';
import 'package:learning/features/auth/domain/auth_state.dart';
import 'package:learning/features/auth/login/login_screen.dart';
import 'package:learning/features/auth/register/register_screen.dart';
import 'package:learning/features/dashboard/home/home_screen.dart';
import 'package:learning/features/issue/create_issue_screen.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/issue/issue_details_screen.dart';
import 'package:learning/features/workspace/domain/models/workspace.dart';
import 'package:learning/features/workspace/workspace_details.dart';
import 'package:learning/features/workspace/workspace_screen.dart';
 
final appRouterProvider = Provider<GoRouter>((ref) {
  late final GoRouter router;

  router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;
      final isAuthRoute = location == '/login' || location == '/register';

      if (authState is AuthChecking) {
        return location == '/loading' ? null : '/loading';
      }

      if (authState is Unauthenticated) {
        return isAuthRoute ? null : '/login';
      }

      if (authState is Authenticated &&
          (isAuthRoute || location == '/loading')) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/loading',
        builder: (context, state) => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/workspaces',
        builder: (context, state) => const WorkspaceScreen(),
      ),
      GoRoute(
        path: '/workspaces/:workspaceId',
        builder: (context, state) {
          final workspace = state.extra as Workspace;
          return WorkspaceDetails(workspace: workspace,);
        },
      ),
      GoRoute(
        path: '/issues/:issueId',
        builder: (context, state){
          final issue = state.extra as Issue;
          return IssueDetailsScreen(issue: issue);
        },
      ),
      GoRoute(
        path: '/create-issue',
        builder: (context, state) {
          final workspace_id = state.extra as int;
          return CreateIssueScreen(workspace_id: workspace_id);
        },
      ),
    ],
  );

  ref.listen<AuthState>(authControllerProvider, (previous, next) {
    router.refresh();
  });
  ref.onDispose(router.dispose);

  return router;
});
