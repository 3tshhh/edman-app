import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/feed_provider.dart';
import '../../common/announcement_banner.dart';
import '../../common/announcement_card.dart';
import '../../common/empty_state.dart';
import '../../common/error_retry_view.dart';
import '../../common/loading_skeleton.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => ref.invalidate(feedProvider),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(feedProvider);
    final profileAsync = ref.watch(volunteerProfileProvider);

    return Scaffold(
      body: feedAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, _) => ErrorRetryView(
          message: error.toString(),
          onRetry: () => ref.invalidate(feedProvider),
        ),
        data: (announcements) {
          final global = announcements
              .where((a) => a.targetGroup == null)
              .toList();
          final area = announcements
              .where((a) => a.targetGroup != null)
              .toList();

          final groupName = profileAsync.whenOrNull(
            data: (v) => v.group,
          );

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(feedProvider);
              await ref.read(feedProvider.future);
            },
            child: ListView(
              padding: const EdgeInsets.only(top: 0, bottom: 24),
              children: [
                const SizedBox(height: 8),
                SafeArea(
                  bottom: false,
                  child: _SectionHeader(
                    title: AppStrings.globalAnnouncements,
                  ),
                ),
                const SizedBox(height: 12),
                if (global.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: EmptyState(message: AppStrings.noAnnouncements),
                  )
                else
                  ...global.map((a) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AnnouncementBanner(
                          announcement: a,
                          onTap: () => context.push(
                            '/home/announcement/${a.id}',
                          ),
                        ),
                      )),
                const SizedBox(height: 16),
                _SectionHeader(
                  title: groupName != null
                      ? '${AppStrings.areaAnnouncementsPrefix} $groupName'
                      : AppStrings.areaAnnouncementsPrefix,
                ),
                const SizedBox(height: 12),
                if (area.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: EmptyState(message: AppStrings.noAnnouncements),
                  )
                else
                  ...area.map((a) => AnnouncementCard(
                        announcement: a,
                        onTap: () => context.push(
                          '/home/announcement/${a.id}',
                        ),
                      )),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.redCTA.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.priority_high,
              size: 16,
              color: AppColors.redCTA,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}
