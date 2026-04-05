import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/auth_provider.dart';
import '../../common/profile_header.dart';
import '../../common/stat_card.dart';
import '../../common/loading_skeleton.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(volunteerProfileProvider);

    return Scaffold(
      body: profileAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (_, _) => _buildFallbackProfile(context, ref),
        data: (volunteer) {
          return SingleChildScrollView(
            child: Column(
              children: [
                ProfileHeader(
                  name: volunteer.fullName ?? AppStrings.nothingToSee,
                  avatarUrl: volunteer.avatarKey,
                  isActive: volunteer.applicationStatus == 'approved',
                ),
                const SizedBox(height: 24),
                Text(
                  AppStrings.achievements,
                  style: AppTextStyles.titleMedium,
                ),
                const SizedBox(height: 12),
                StatCard(
                  value: volunteer.totalHours.toStringAsFixed(0),
                  label: AppStrings.volunteerHours,
                ),
                StatCard(
                  value: volunteer.totalCompletedTasks.toString(),
                  label: AppStrings.completedTasks,
                ),
                StatCard(
                  value: volunteer.totalVisitedPlaces.toString(),
                  label: AppStrings.visitedPlaces,
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgCard,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          AppStrings.currentVolunteering,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecond,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.nothingToSee,
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textPrimary,
                    ),
                    child: const Text(AppStrings.information),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ElevatedButton.icon(
                    onPressed: () => _logout(context, ref),
                    icon: const Icon(Icons.logout),
                    label: const Text(AppStrings.logout),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redCTA,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFallbackProfile(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const ProfileHeader(
            name: '',
            isActive: false,
          ),
          const SizedBox(height: 48),
          Text(
            AppStrings.nothingToSee,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ElevatedButton(
              onPressed: () => ref.invalidate(volunteerProfileProvider),
              child: const Text(AppStrings.retry),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ElevatedButton.icon(
              onPressed: () => _logout(context, ref),
              icon: const Icon(Icons.logout),
              label: const Text(AppStrings.logout),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redCTA,
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.logout();
    } catch (_) {}
    final authService = ref.read(authServiceProvider);
    await authService.clearAll();
    if (context.mounted) context.go(kLogin);
  }
}
