import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../providers/session_provider.dart';
import '../../../providers/task_provider.dart';
import '../../common/empty_state.dart';
import '../../common/error_retry_view.dart';
import '../../common/loading_skeleton.dart';
import '../../common/task_card.dart';
import 'active_session_page.dart';

class TasksTabPage extends ConsumerWidget {
  const TasksTabPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeSessionAsync = ref.watch(activeSessionProvider);

    return activeSessionAsync.when(
      loading: () => const Scaffold(body: LoadingSkeleton()),
      error: (_, __) => const _CampaignsView(),
      data: (session) {
        if (session != null) {
          return const ActiveSessionPage();
        }
        return const _CampaignsView();
      },
    );
  }
}

class _CampaignsView extends ConsumerWidget {
  const _CampaignsView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(myTasksProvider);

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: SafeArea(
        child: tasksAsync.when(
          loading: () => const LoadingSkeleton(),
          error: (error, _) => ErrorRetryView(
            message: error.toString(),
            onRetry: () => ref.invalidate(myTasksProvider),
          ),
          data: (tasks) {
            final available = tasks
                .where((t) => t.status.toLowerCase() == 'open')
                .toList();
            return RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(myTasksProvider);
                ref.invalidate(activeSessionProvider);
                await ref.read(myTasksProvider.future);
              },
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            AppStrings.todayTasks,
                            style: AppTextStyles.titleLarge,
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.task_alt_outlined,
                            color: AppColors.brand,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (available.isEmpty)
                    SliverFillRemaining(
                      child: EmptyState(
                        message: AppStrings.noTasksToday,
                      ),
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final task = available[index];
                          return TaskCard(
                            task: task,
                            onTap: () => context.push('/tasks/${task.id}'),
                          );
                        },
                        childCount: available.length,
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
