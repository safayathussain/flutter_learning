import 'package:flutter/material.dart';

class PriorityStatus extends StatelessWidget {
  const PriorityStatus({
    super.key,
    required this.priority,
  });

  final String priority;

  @override
  Widget build(BuildContext context) {
    final normalizedPriority = priority.toLowerCase();

    final (label, backgroundColor, textColor) = switch (normalizedPriority) {
      'lowest' => ('Lowest', Colors.grey.shade200, Colors.grey.shade700),
      'low' => ('Low', Colors.green.shade100, Colors.green.shade700),
      'medium' => ('Medium', Colors.blue.shade100, Colors.blue.shade700),
      'high' => ('High', Colors.yellow.shade200, Colors.orange.shade700),
      'highest' => ('Highest', Colors.red.shade100, Colors.red.shade700),
      _ => (priority, Colors.grey.shade200, Colors.grey.shade700),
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