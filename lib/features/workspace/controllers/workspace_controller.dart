import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/features/auth/controllers/auth_controller.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/data/datasources/workspace_data_source.dart';
import 'package:learning/features/workspace/data/repositories/workspace_repository.dart';
import 'package:learning/features/workspace/domain/models/member.dart';
import 'package:learning/features/workspace/domain/models/workspace.dart';

final workspaceDataSourceProvider = Provider<WorkspaceDataSource>((ref) {
  final dio = ref.watch(dioClientProvider).dio;
  return WorkspaceDataSource(dio: dio);
});

final workspaceRepositoryProvider = Provider<WorkspaceRepository>((ref) {
  return WorkspaceRepository(
    remoteDataSource: ref.watch(workspaceDataSourceProvider),
  );
});

final workspacesProvider = FutureProvider<List<Workspace>>((ref) async {
  // Re-fetch automatically if the logged-in user changes
  ref.watch(authControllerProvider);

  final repo = ref.watch(workspaceRepositoryProvider);
  return repo.get_workspaces();
});

final workspaceIssuesProvider = FutureProvider.family<List<Issue>, String>((ref, id) async {
  ref.watch(authControllerProvider);
  final repo = ref.watch(workspaceRepositoryProvider);
  return repo.get_workspace_issues(id);
});
final workspaceMemberProvider = FutureProvider.family<List<WorkspaceMember>, String>((ref, id) async {
  ref.watch(authControllerProvider);
  final repo = ref.watch(workspaceRepositoryProvider);
  return repo.get_workspace_members(id);
});

