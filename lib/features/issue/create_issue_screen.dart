import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/app/widgets/button.dart';
import 'package:go_router/go_router.dart';
import 'package:learning/app/widgets/input.dart';
import 'package:learning/app/widgets/select_input.dart';
import 'package:learning/features/issue/controllers/issue_controller.dart';
import 'package:learning/features/workspace/controllers/workspace_controller.dart';

class CreateIssueScreen extends ConsumerStatefulWidget {
  const CreateIssueScreen({super.key, required this.workspace_id});
  final int workspace_id;
  @override
  ConsumerState<CreateIssueScreen> createState() => _CreateIssueScreenState();
}

class _CreateIssueScreenState extends ConsumerState<CreateIssueScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  late int workspace_id;
  String _issueType = 'task';
  String _status = 'todo';
  String _priority = 'medium';
  String? _assignee;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    workspace_id = widget.workspace_id;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _createIssue() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title is required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final issueData = {
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'issue_type': _issueType,
        'status': _status,
        'priority': _priority,
        'assignee_id': _assignee == null ? null : int.parse(_assignee!),
        'workspace_id': workspace_id
      };

      // Call your repository here.
      await ref.read(issueRepositoryProvider).createIssue(
            title: issueData['title'] as String,
            description: issueData['description'] as String,
            issueType: issueData['issue_type'] as String,
            status: issueData['status'] as String,
            priority: issueData['priority'] as String,
            assigneeId: issueData['assignee_id'] as int?,
            workspace_id: workspace_id,
          ); 
      ref.invalidate(workspaceIssuesProvider('$workspace_id')); 
      if (!mounted) return; 
      context.pop();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create an issue'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextInput(
                controller: _titleController,
                labelText: 'Title',
                hintText: 'What needs to be done?',
              ),
              const SizedBox(height: 15),
              TextInput(
                controller: _descriptionController,
                labelText: 'Description',
                hintText: 'Add more details here...',
                maxLines: 5,
              ),
              const SizedBox(height: 15),
              SelectInput(
                labelText: 'Type',
                value: _issueType,
                options: [
                  {'value': 'task', 'label': 'Task'},
                  {'value': 'bug', 'label': 'Bug'},
                  {'value': 'story', 'label': 'Story'},
                  {'value': 'epic', 'label': 'Epic'},
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _issueType = value);
                },
              ),
              const SizedBox(height: 15),
              SelectInput(
                labelText: 'Status',
                value: _status,
                options: [
                  {'value': 'todo', 'label': 'To Do'},
                  {'value': 'in_progress', 'label': 'In Progress'},
                  {'value': 'done', 'label': 'Done'},
                  {'value': 'backlog', 'label': 'Backlog'},
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _status = value);
                },
              ),
              const SizedBox(height: 15),
              SelectInput(
                labelText: 'Priority',
                value: _priority,
                options: [
                  {'value': 'lowest', 'label': 'Lowest'},
                  {'value': 'low', 'label': 'Low'},
                  {'value': 'medium', 'label': 'Medium'},
                  {'value': 'high', 'label': 'High'},
                  {'value': 'highest', 'label': 'Highest'},
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _priority = value);
                },
              ),
              const SizedBox(height: 15),
              SelectInput(
                labelText: 'Assignee',
                value: _assignee ?? '',
                options: [
                  {'value': '', 'label': 'Unassigned'},
                  {'value': '1', 'label': 'Safayat'},
                  {'value': '2', 'label': 'User'},
                ],
                onChanged: (value) {
                  setState(() => _assignee = value);
                },
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: Button(
                      text: 'Cancel',
                      size: ButtonSize.lg,
                      onPressed: () => context.pop(),
                      buttonType: 'secondary',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Button(
                      text: _isSubmitting ? 'Creating...' : 'Create Issue',
                      size: ButtonSize.lg,
                      onPressed: _isSubmitting ? null : _createIssue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
