class Workspace {
  final num id;
  final int member_count;
  final String name;
  final String slug;
  final num created_by;
  final DateTime created_at;

  const Workspace(
      {required this.id,
      required this.created_at,
      required this.member_count,
      required this.created_by,
      required this.name,
      required this.slug});

  factory Workspace.fromJson(Map<String, dynamic> json) {
    return Workspace(
      id: json['id'] as int,
      member_count: json['member_count'] as int,
      name: json['name'] as String,
      slug: json['slug'] as String,
      created_at: DateTime.parse(json['created_at'] as String),
      created_by: json['created_by'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'member_count': member_count,
      'name': name,
      'slug': slug,
      'created_at': created_at,
      'created_by': created_by
    };
  }
}
