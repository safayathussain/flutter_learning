import 'package:dio/dio.dart';

class IssueDataSource {
  IssueDataSource({required this.dio});

  final Dio dio;

  Future<Map<String, dynamic>> updateIssue(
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
    final data = <String, dynamic>{
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (issueType != null) 'issue_type': issueType,
      if (status != null) 'status': status,
      if (priority != null) 'priority': priority,
      if (updateAssignee) 'assignee_id': assigneeId,
      if (dueDate != null) 'due_date': dueDate.toIso8601String(),
    };
    if (data.isEmpty) {
      throw ArgumentError('Provide at least one field to update.');
    }

    final response = await dio.patch<Map<String, dynamic>>(
      'workspaces/$workspace_id/issues/$issueId',
      data: data,
    );
    print(response);

    final updatedIssue = response.data;
    if (updatedIssue == null) {
      throw const FormatException('The server returned no issue data.');
    }

    return updatedIssue;
  }

  Future<Map<String, dynamic>> createIssue(
      {String? title,
      String? description,
      String? issueType,
      String? status,
      String? priority,
      int? assigneeId,
      DateTime? dueDate,
      required int workspace_id}) async {
    final data = <String, dynamic>{
      'title': title,
      'description': description,
      'issue_type': issueType,
      'status': status,
      'priority': priority,
      'assignee_id': assigneeId,
      'due_date': dueDate?.toIso8601String(),
    };
    if (data.isEmpty) {
      throw ArgumentError('Provide at least one field to update.');
    }

    final response = await dio.post<Map<String, dynamic>>(
      'workspaces/$workspace_id/issues',
      data: data,
    );
    print(response);

    final createdIssue = response.data;
    if (createdIssue == null) {
      throw const FormatException('The server returned no issue data.');
    }

    return createdIssue;
  }

  Future<Map<String, dynamic>> deleteIssue(
      {required int issueId, required int workspaceId}) async {
    final response = await dio.delete<Map<String, dynamic>>(
        'workspaces/$workspaceId/issues/$issueId');
    print(response);

    // final deletedIssue = response.data;
    // if (deletedIssue == null) {
    //   throw const FormatException('The server returned no issue data.');
    // }

    return {};
  }
}
