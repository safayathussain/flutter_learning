import 'package:flutter/material.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/widgets/backlog_screen.dart';
import 'package:learning/features/workspace/widgets/done_screen.dart';
import 'package:learning/features/workspace/widgets/in_progress_screen.dart';
import 'package:learning/features/workspace/widgets/to_do_screen.dart';

class WorkspaceDetailTab extends StatelessWidget {
  const WorkspaceDetailTab({super.key, required this.issues});
  final List<Issue> issues;
  List<Issue> filterByStatus(String status) {
  final wanted = status.toLowerCase();

  return issues
      .where((issue) => issue.status.toLowerCase() == wanted)
      .toList();
}
  @override
  Widget build(BuildContext context) { 
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 221, 224, 230),
              borderRadius: BorderRadius.circular(16),
            ),
            child: TabBar(
              labelPadding: const EdgeInsets.symmetric(horizontal: 0),
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.black54,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              tabs: [
                Tab(text: 'To Do'),
                Tab(text: 'In Progress'),
                Tab(text: 'Done'),
                Tab(text: 'Backlog'),
              ],
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: TabBarView(
              children: [
                ToDoScreen(filterByStatus: filterByStatus),
                InProgressScreen(filterByStatus: filterByStatus),
                DoneScreen(filterByStatus: filterByStatus),
                BacklogScreen(filterByStatus: filterByStatus)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
