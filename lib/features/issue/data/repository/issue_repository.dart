import 'package:dio/dio.dart';
import 'package:learning/features/issue/data/datasources/issue_data_source.dart';
import 'package:learning/features/issue/domain/models/issue.dart';

class IssueRepository {
  final IssueDataSource remoteDataSource;

  IssueRepository({
    required this.remoteDataSource,
  });

  Future<Issue> updateIssue(
      {required int issueId,
      String? title,
      String? description,
      String? issueType,
      String? status,
      String? priority,
      int? assigneeId,
      bool updateAssignee = false,
      DateTime? dueDate,
      required int workspace_id}) async {
    try {
      final response = await remoteDataSource.updateIssue(
          issueId: issueId,
          title: title,
          description: description,
          issueType: issueType,
          status: status,
          priority: priority,
          assigneeId: assigneeId,
          updateAssignee: updateAssignee,
          dueDate: dueDate,
          workspace_id: workspace_id);

      return Issue.fromJson(response);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Something went wrong. Please try again.');
    }
  }

  Future<Issue> createIssue(
      {String? title,
      String? description,
      String? issueType,
      String? status,
      String? priority,
      int? assigneeId,
      DateTime? dueDate,
      required int workspace_id}) async {
    try {
      final response = await remoteDataSource.createIssue(
          title: title,
          description: description,
          issueType: issueType,
          status: status,
          priority: priority,
          assigneeId: assigneeId,
          dueDate: dueDate,
          workspace_id: workspace_id);

      return Issue.fromJson(response);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Something went wrong. Please try again.');
    }
  }

  Future<void> deleteIssue({
    required int issueId,
    required int workspaceId,
  }) async {
    try {
      await remoteDataSource.deleteIssue(
        issueId: issueId,
        workspaceId: workspaceId,
      );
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
