import 'package:flutter/material.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/widgets/issue_card.dart';

class InProgressScreen extends StatelessWidget {
  const InProgressScreen({super.key,required this.filterByStatus});
  final List<Issue> Function(String status) filterByStatus;

  @override
  Widget build(BuildContext context) {
    final issues = filterByStatus('in_progress');
    return ListView.builder(
      itemCount: issues.length,
      itemBuilder: (context, index) {
        return IssueCard(issue: issues[index]);
      },
    );

  }
}
