import 'package:flutter/material.dart';

class IssueTypeBadge extends StatelessWidget {
  const IssueTypeBadge({
    super.key,
    required this.type,
  });

  final String type;

  @override
  Widget build(BuildContext context) {
    final normalizedType = type.toLowerCase();

    final (label, backgroundColor, textColor) = switch (normalizedType) {
      'bug' => ('Bug', Colors.red.shade100, Colors.red.shade700),
      'task' => ('Task', Colors.cyan.shade200, Colors.blue.shade600),
      'story' => ('Story', Colors.green.shade100, Colors.green.shade700),
      'epic' => ('Epic', Colors.purple.shade100, Colors.purple.shade700),
      _ => (type, Colors.grey.shade200, Colors.grey.shade700),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}