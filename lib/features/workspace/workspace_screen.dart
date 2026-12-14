import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learning/app/widgets/navbar.dart';
import 'package:learning/features/workspace/controllers/workspace_controller.dart';
import 'package:learning/features/workspace/widgets/workspace_card.dart';

class WorkspaceScreen extends ConsumerWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspacesAsync = ref.watch(workspacesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose a workspace'),
      ),
      bottomNavigationBar: const Navbar(selectedIndex: 1),
      body: SafeArea(
        child: workspacesAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, _) => Center(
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
                    onPressed: () => ref.invalidate(workspacesProvider),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
          data: (workspaces) {
            if (workspaces.isEmpty) {
              return const Center(
                child: Text('No workspaces yet.'),
              );
            }

            return RefreshIndicator(
              onRefresh: () => ref.refresh(workspacesProvider.future),
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: workspaces.length,
                itemBuilder: (context, index) {
                  final workspace = workspaces[index]; 
                  return WorkspaceCard(
                    name: workspace.name,
                    members: workspace.member_count, // Replace when your API returns member count
                    onTap: () {
                      context.push('/workspaces/${workspace.id}', extra: workspace);
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}