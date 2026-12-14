import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/app/widgets/button.dart';
import 'package:learning/features/workspace/controllers/workspace_controller.dart';
import 'package:learning/features/workspace/domain/models/workspace.dart';
import 'package:learning/features/workspace/widgets/workspace_detail_tab.dart';
import 'package:go_router/go_router.dart';

class WorkspaceDetails extends ConsumerWidget {
  const WorkspaceDetails({super.key, required this.workspace});
  final Workspace workspace;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuesAsync = ref.watch(workspaceIssuesProvider('${workspace.id}'));
    return Scaffold(
      appBar: AppBar(
        title: Text(workspace.name),
      ),
      body: SafeArea(
        child: issuesAsync.when(
          data: (issues) {
            if (issues.isEmpty) {
              return const Center(
                child: Text('No issues yet.'),
              );
            }

            return RefreshIndicator(
              onRefresh: () => ref.refresh(
                workspaceIssuesProvider('1').future,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  left: 20,
                  right: 20,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: WorkspaceDetailTab(
                        issues: issues,
                      ),
                    ),
                  ],
                ),
              ),
            );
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
                    error.toString().replaceFirst('Exception: ', ''),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      ref.invalidate(workspaceIssuesProvider('${workspace.id}'));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Button(
        buttonType: "primary",
        text: "+ Create",
        size: ButtonSize.xl,
        onPressed: () {
          context.push('/create-issue', extra: workspace.id);
        },
      ),
    );
  }
}
