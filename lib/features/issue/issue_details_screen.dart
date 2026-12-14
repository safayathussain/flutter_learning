import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learning/app/constants/colors.dart';
import 'package:learning/app/widgets/button.dart';
import 'package:learning/app/widgets/select_input.dart';
import 'package:learning/features/issue/controllers/issue_controller.dart';
import 'package:learning/features/issue/domain/models/issue.dart';
import 'package:learning/features/workspace/controllers/workspace_controller.dart';
import 'package:learning/features/workspace/widgets/issue_status.dart';
import 'package:learning/features/workspace/widgets/priority_status.dart';

class IssueDetailsScreen extends ConsumerStatefulWidget {
  const IssueDetailsScreen({super.key, required this.issue});

  final Issue issue;

  @override
  ConsumerState<IssueDetailsScreen> createState() => _IssueDetailsScreenState();
}

class _IssueDetailsScreenState extends ConsumerState<IssueDetailsScreen> {
  late Issue currentIssue;

  @override
  void initState() {
    super.initState();
    currentIssue = widget.issue;
  }

  @override
  Widget build(BuildContext context) {
    final membersAsync =
        ref.watch(workspaceMemberProvider('${currentIssue.workspace_id}'));
    return Scaffold(
        appBar: AppBar(
          title: Text('Issue Details ${currentIssue.assignee_id}'),
        ),
        body: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentIssue.title,
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    PriorityStatus(priority: currentIssue.priority),
                    SizedBox(width: 10),
                    IssueTypeBadge(type: currentIssue.issue_type),
                    SizedBox(width: 20),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Assignee:'),
                      Text(
                        currentIssue.assignee?['full_name'] ?? 'Unassigned',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: (currentIssue
                                      .assignee?['full_name']?.isNotEmpty ??
                                  false)
                              ? Colors.black
                              : AppColors.danger,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text('Created By:'),
                      Text(
                        'Safayat',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      SizedBox(height: 10),
                      Text('Due Date:'),
                      Text(
                        '${currentIssue.due_date}',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Description',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          )),
                      SizedBox(height: 5),
                      Text(
                          currentIssue.description ?? 'No Description Provided')
                    ],
                  ),
                ),
                SizedBox(height: 20),
                SelectInput(
                  labelText: 'Priority',
                  value: currentIssue.priority,
                  options: [
                    {'label': 'Lowest', 'value': 'lowest'},
                    {'label': 'Low', 'value': 'low'},
                    {'label': 'Medium', 'value': 'medium'},
                    {'label': 'High', 'value': 'high'},
                    {'label': 'Highest', 'value': 'highest'},
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    await ref.read(issueRepositoryProvider).updateIssue(
                          issueId: currentIssue.id,
                          priority: value,
                          workspace_id: currentIssue.workspace_id,
                        );
                    ref.invalidate(workspaceIssuesProvider(
                        '${currentIssue.workspace_id}'));
                  },
                ),
                SizedBox(height: 10),
                SelectInput(
                  labelText: 'Status',
                  value: currentIssue.status ?? 'todo',
                  options: [
                    {'label': 'To Do', 'value': 'todo'},
                    {'label': 'In Progress', 'value': 'in_progress'},
                    {'label': 'Done', 'value': 'done'},
                    {'label': 'Backlog', 'value': 'backlog'},
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    await ref.read(issueRepositoryProvider).updateIssue(
                          issueId: currentIssue.id,
                          status: value,
                          workspace_id: currentIssue.workspace_id,
                        );
                    ref.invalidate(workspaceIssuesProvider(
                        '${currentIssue.workspace_id}'));
                  },
                ),
                SizedBox(height: 10),
                SelectInput(
                  labelText: 'Type',
                  value: currentIssue.issue_type,
                  options: [
                    {'label': 'Bug', 'value': 'bug'},
                    {'label': 'Task', 'value': 'task'},
                    {'label': 'Story', 'value': 'story'},
                    {'label': 'Epic', 'value': 'epic'},
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    await ref.read(issueRepositoryProvider).updateIssue(
                          issueId: currentIssue.id,
                          issueType: value,
                          workspace_id: currentIssue.workspace_id,
                        );
                    ref.invalidate(workspaceIssuesProvider(
                        '${currentIssue.workspace_id}'));
                  },
                ),
                SizedBox(height: 10),
                membersAsync.when(
                    data: (data) {
                      return RefreshIndicator(
                          onRefresh: () => ref.refresh(
                                workspaceMemberProvider(
                                        '${currentIssue.workspace_id}')
                                    .future,
                              ),
                          child: SelectInput(
                            labelText: 'Assignee',
                            value: currentIssue.assignee_id?.toString() ?? '',
                            options: [
                              ...data.map((member) => {
                                    'label': member.user.full_name,
                                    'value': member.user_id.toString(),
                                  }),
                              {
                                'label': 'Unassigned',
                                'value': '',
                              },
                            ],
                            onChanged: (value) async {
                              if (value == null) return;

                              final selectedMember = data.firstWhere(
                                (element) =>
                                    element.user_id.toString() == value,
                              );
                              await ref
                                  .read(issueRepositoryProvider)
                                  .updateIssue(
                                    issueId: currentIssue.id,
                                    updateAssignee: true,
                                    assigneeId:
                                        value.isEmpty ? null : int.parse(value),
                                    workspace_id: currentIssue.workspace_id,
                                  );
                              if (!mounted) return;
                              if (value == '') {
                                setState(() {
                                  currentIssue = currentIssue.copyWith(
                                    clearAssignee: true,
                                  );
                                });
                              } else {
                                setState(() {
                                  currentIssue = currentIssue.copyWith(
                                    assignee_id: selectedMember.user_id,
                                    assignee: {
                                      'full_name':
                                          selectedMember.user.full_name,
                                    },
                                  );
                                });
                              }

                              ref.invalidate(
                                workspaceIssuesProvider(
                                    '${currentIssue.workspace_id}'),
                              );
                            },
                          ));
                    },
                    loading: () => const Center(
                          child: CircularProgressIndicator(),
                        ),
                    error: (error, stackTrace) => Center(
                            child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                error
                                    .toString()
                                    .replaceFirst('Exception: ', ''),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: () {
                                  ref.invalidate(workspaceMemberProvider(
                                      '${currentIssue.workspace_id}'));
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ))),
                SizedBox(height: 20),
                Button(
                  text: 'Delete',
                  buttonType: 'danger',
                  isFullWidth: true,
                  onPressed: () async{ 
                    await ref.read(issueRepositoryProvider).deleteIssue(
                      issueId: currentIssue.id,
                      workspaceId: currentIssue.workspace_id,
                    );
                    ref.invalidate(workspaceIssuesProvider(
                        '${currentIssue.workspace_id}'));
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Issue deleted successfully'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    context.pop();
                  },
                  size: ButtonSize.xl,
                )
              ],
            ),
          ),
        )));
  }
}
