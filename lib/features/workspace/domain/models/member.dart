class WorkspaceUser {
  final int id;
  final String username;
  final String email;
  final String full_name;

  const WorkspaceUser({
    required this.id,
    required this.username,
    required this.email,
    required this.full_name,
  });

  factory WorkspaceUser.fromJson(Map<String, dynamic> json) {
    return WorkspaceUser(
      id: json['id'] as int,
      username: json['username'] as String,
      email: json['email'] as String,
      full_name: json['full_name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'full_name': full_name,
    };
  }
}

class WorkspaceMember {
  final int id;
  final int workspace_id;
  final int user_id;
  final String role;
  final DateTime created_at;
  final WorkspaceUser user;

  const WorkspaceMember({
    required this.id,
    required this.workspace_id,
    required this.user_id,
    required this.role,
    required this.created_at,
    required this.user,
  });

  factory WorkspaceMember.fromJson(Map<String, dynamic> json) {
    return WorkspaceMember(
      id: json['id'] as int,
      workspace_id: json['workspace_id'] as int,
      user_id: json['user_id'] as int,
      role: json['role'] as String,
      created_at: DateTime.parse(json['created_at'] as String),
      user: WorkspaceUser.fromJson(
        json['user'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workspace_id': workspace_id,
      'user_id': user_id,
      'role': role,
      'created_at': created_at.toIso8601String(),
      'user': user.toJson(),
    };
  }
}