class Issue {
  final int id;
  final int workspace_id;
  final String title;
  final String? description;
  final String issue_type;
  final String status;
  final String priority;
  final int reporter_id;
  final int? assignee_id;
  final DateTime? due_date;
  final DateTime? created_at;
  final Map? assignee;

  const Issue({
    required this.id,
    required this.workspace_id,
    required this.title,
    this.description,
    required this.issue_type,
    required this.status,
    required this.priority,
    required this.reporter_id,
    this.assignee_id,
    this.assignee,
    this.due_date,
    this.created_at,
  });
  Issue copyWith({
    String? title,
    String? description,
    String? issue_type,
    String? status,
    String? priority,
    int? assignee_id,
    Map<String, dynamic>? assignee,
    bool clearAssignee = false,
  }) {
    return Issue(
      id: id,
      workspace_id: workspace_id,
      title: title ?? this.title,
      description: description ?? this.description,
      issue_type: issue_type ?? this.issue_type,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      reporter_id: reporter_id,
      assignee_id: clearAssignee ? null : (assignee_id ?? this.assignee_id),
      assignee: clearAssignee ? null : (assignee ?? this.assignee),
      due_date: due_date,
      created_at: created_at,
    );
  }

  factory Issue.fromJson(Map<String, dynamic> json) {
    return Issue(
      id: json['id'] as int,
      workspace_id: json['workspace_id'] as int,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      issue_type: json['issue_type'] as String,
      status: json['status'] as String,
      priority: json['priority'] as String,
      reporter_id: json['reporter_id'] as int,
      assignee_id: json['assignee_id'] as int?,
      assignee: json['assignee'] as Map?,
      due_date: json['due_date'] != null
          ? DateTime.parse(json['due_date'] as String)
          : null,
      created_at: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workspace_id': workspace_id,
      'title': title,
      'description': description,
      'issue_type': issue_type,
      'status': status,
      'priority': priority,
      'reporter_id': reporter_id,
      'assignee_id': assignee_id,
      'due_date': due_date?.toIso8601String(),
      'created_at': created_at?.toIso8601String(),
    };
  }
}
