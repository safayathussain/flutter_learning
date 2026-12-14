import 'package:dio/dio.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/data/datasources/workspace_data_source.dart';
import 'package:learning/features/workspace/domain/models/member.dart';
import 'package:learning/features/workspace/domain/models/workspace.dart';
 
class WorkspaceRepository {
  final WorkspaceDataSource remoteDataSource; 

  WorkspaceRepository({
    required this.remoteDataSource, 
  });

  // get workspaces
  Future<List<Workspace>> get_workspaces() async {
    try {
      final response = await remoteDataSource.fetchWorkspaces();
      return response.map((e) => Workspace.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('Something went wrong. Please try again.');
    }
  }
  Future<List<Issue>> get_workspace_issues(String id) async {
    try {
      final response = await remoteDataSource.fetchWorkspaceIssues(id);
      return response.map((e) => Issue.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) { 
      if (e is Exception) rethrow;

      throw Exception('Something went wrong. Please try again.');
    }
  }
  Future<List<WorkspaceMember>> get_workspace_members(String id) async {
    try {
      final response = await remoteDataSource.fetchWorkspaceMembers(id);
      return response.map((e) => WorkspaceMember.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) { 
      if (e is Exception) rethrow;

      throw Exception('Something went wrong. Please try again.');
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
