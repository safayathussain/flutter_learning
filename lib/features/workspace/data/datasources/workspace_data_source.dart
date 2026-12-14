import 'package:dio/dio.dart';

class WorkspaceDataSource {
  final Dio dio;

  WorkspaceDataSource({
    required this.dio,
  });

  // Fetch workspaces
  Future<List<Map<String, dynamic>>> fetchWorkspaces() async {
    final response = await dio.get('/workspaces');
    return List<Map<String, dynamic>>.from(response.data);
  }
  // Fetch workspace issues
  Future<List<Map<String, dynamic>>> fetchWorkspaceIssues(String id) async {
    final response = await dio.get('/workspaces/$id/issues');
    return List<Map<String, dynamic>>.from(response.data);
  }
  // Fetch workspace members
  Future<List<Map<String, dynamic>>> fetchWorkspaceMembers(String id) async {
    final response = await dio.get('/workspaces/$id/members');
    return List<Map<String, dynamic>>.from(response.data);
  }
}
