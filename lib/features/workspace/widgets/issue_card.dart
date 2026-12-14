import 'package:flutter/material.dart';
import 'package:learning/app/constants/colors.dart';
import 'package:go_router/go_router.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/widgets/issue_status.dart';
import 'package:learning/features/workspace/widgets/priority_status.dart';

class IssueCard extends StatelessWidget {
  const IssueCard({super.key, required this.issue});
  final Issue issue;
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          context.push('/issues/${issue.id}', extra: issue);
        },
        child: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: Colors.white,
              border: Border.all(color: AppColors.border)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                issue.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                 PriorityStatus(priority: issue.priority),
                  SizedBox(width: 10),
                  IssueTypeBadge(type: issue.issue_type),
                  SizedBox(width: 20),
                  // Expanded(
                  //   child: Text(
                  //     "Assigned to: Safayat",
                  //     maxLines: 1,
                  //     overflow: TextOverflow.ellipsis,
                  //   ),
                  // ),
                ],
              )
            ],
          ),
        ));
  }
}
