import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/features/auth/controllers/auth_controller.dart';
import 'package:learning/features/issue/data/datasources/issue_data_source.dart';
import 'package:learning/features/issue/data/repository/issue_repository.dart';

final issueDataSourceProvider = Provider<IssueDataSource>((ref) {
  final dio = ref.watch(dioClientProvider).dio;
  return IssueDataSource(dio: dio);
});

final issueRepositoryProvider = Provider<IssueRepository>((ref) {
  return IssueRepository(
    remoteDataSource: ref.watch(issueDataSourceProvider),
  );
});