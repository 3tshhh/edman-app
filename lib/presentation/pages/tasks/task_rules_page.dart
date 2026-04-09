import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../providers/rules_provider.dart';
import '../../../providers/session_provider.dart';
import '../../../providers/task_provider.dart';
import '../../common/error_retry_view.dart';
import '../../common/loading_skeleton.dart';

class TaskRulesPage extends ConsumerWidget {
  final String campaignId;

  const TaskRulesPage({super.key, required this.campaignId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rulesAsync = ref.watch(rulesProvider);
    final enrollState = ref.watch(enrollNotifierProvider);
    final isLoading = enrollState is AsyncLoading;

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: rulesAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, _) => ErrorRetryView(
          message: error.toString(),
          onRetry: () => ref.invalidate(rulesProvider),
        ),
        data: (rules) {
          final ruleItems = rules.content
              .split('\n')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList();

          return Column(
            children: [
              // Top bar
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 40),
                      Row(
                        children: [
                          const Icon(Icons.rule_outlined, color: AppColors.brand),
                          const SizedBox(width: 8),
                          Text('القوانين', style: AppTextStyles.titleLarge),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.bgCard,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.chevron_right,
                              color: AppColors.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Rules list
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  itemCount: ruleItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.bgCard,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        ruleItems[index],
                        style: AppTextStyles.bodyMedium.copyWith(height: 1.6),
                        textAlign: TextAlign.right,
                      ),
                    );
                  },
                ),
              ),
              // اوافق button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () => _onAgree(context, ref),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brand,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor:
                          AppColors.brand.withValues(alpha: 0.6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            'اوافق',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _onAgree(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(enrollNotifierProvider.notifier);
    final success = await notifier.confirmAndEnroll(campaignId);
    if (success && context.mounted) {
      // Invalidate active session so the tab re-fetches and shows active session page
      ref.invalidate(activeSessionProvider);
      context.go('/tasks');
    } else if (context.mounted) {
      final state = ref.read(enrollNotifierProvider);
      final message = state.maybeWhen(
        error: (e, _) => e.toString(),
        orElse: () => 'حدث خطأ، حاول مجدداً',
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.redCTA,
        ),
      );
    }
  }
}
