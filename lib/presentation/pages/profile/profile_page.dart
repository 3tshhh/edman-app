import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../data/models/session_model.dart';
import '../../../data/models/task_model.dart';
import '../../../data/models/volunteer_model.dart';
import '../../../providers/session_provider.dart';
import '../../common/empty_state.dart';
import '../../common/profile_header.dart';
import '../../common/session_history_item.dart';

// ─── Mock data ────────────────────────────────────────────────────────────────
final _mockVolunteer = VolunteerModel(
  id: 'mock-001',
  fullName: 'أحمد محمد علي',
  applicationStatus: 'approved',
  governorate: 'الجيزة',
  area: 'الهرم',
  educationalLevel: 'جامعي',
  hasCar: true,
  totalHours: 48,
  totalCompletedTasks: 12,
  totalVisitedPlaces: 5,
);

final _mockHistory = <SessionModel>[
  SessionModel(
    id: 'session-h-001',
    status: 'completed',
    enrolledAt: DateTime(2025, 3, 10),
    startedAt: DateTime(2025, 3, 10, 9, 0),
    endedAt: DateTime(2025, 3, 10, 13, 30),
    task: TaskModel(
      id: 'task-h-001',
      title: 'حملة ميدان الإسماعيلية',
      scheduledDate: DateTime(2025, 3, 10),
      startTime: DateTime(2025, 3, 10, 9, 0),
      endTime: DateTime(2025, 3, 10, 13, 30),
      status: 'closed',
    ),
  ),
  SessionModel(
    id: 'session-h-002',
    status: 'left_early',
    enrolledAt: DateTime(2025, 2, 20),
    startedAt: DateTime(2025, 2, 20, 10, 0),
    endedAt: DateTime(2025, 2, 20, 11, 15),
    task: TaskModel(
      id: 'task-h-002',
      title: 'حملة حي الدقي',
      scheduledDate: DateTime(2025, 2, 20),
      startTime: DateTime(2025, 2, 20, 10, 0),
      endTime: DateTime(2025, 2, 20, 14, 0),
      status: 'closed',
    ),
  ),
  SessionModel(
    id: 'session-h-003',
    status: 'completed',
    enrolledAt: DateTime(2025, 1, 15),
    startedAt: DateTime(2025, 1, 15, 8, 0),
    endedAt: DateTime(2025, 1, 15, 12, 0),
    task: TaskModel(
      id: 'task-h-003',
      title: 'حملة مسجد السيدة زينب',
      scheduledDate: DateTime(2025, 1, 15),
      startTime: DateTime(2025, 1, 15, 8, 0),
      endTime: DateTime(2025, 1, 15, 12, 0),
      status: 'closed',
    ),
  ),
];

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _infoExpanded = false;

  @override
  Widget build(BuildContext context) {
    final activeSession = ref.watch(activeSessionProvider).valueOrNull;

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: _buildBody(
        context,
        ref,
        _mockVolunteer,
        activeSession,
        _mockHistory,
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    VolunteerModel volunteer,
    SessionModel? activeSession,
    List<SessionModel> history,
  ) {
    final isActive = volunteer.applicationStatus?.toLowerCase() == 'approved';

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(activeSessionProvider);
        await ref.read(activeSessionProvider.future);
      },
      child: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: ProfileHeader(
              name: volunteer.fullName ?? '',
              avatarUrl: volunteer.avatarKey,
              isActive: isActive,
              onSettingsTap: () => context.push(kSettings),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ─── إنجازاتك ───
                _LabeledCard(
                  label: AppStrings.achievements,
                  child: Column(
                    children: [
                      _StatRow(
                        value: volunteer.totalHours.toStringAsFixed(0),
                        label: AppStrings.volunteerHours,
                      ),
                      const SizedBox(height: 6),
                      _StatRow(
                        value: volunteer.totalCompletedTasks.toString(),
                        label: AppStrings.completedTasks,
                      ),
                      const SizedBox(height: 6),
                      _StatRow(
                        value: volunteer.totalVisitedPlaces.toString(),
                        label: AppStrings.visitedPlaces,
                      ),
                    ],
                  ),
                ),

                // ─── التطوعات الحالية (only when active) ───
                if (activeSession != null) ...[
                  const SizedBox(height: 16),
                  _LabeledCard(
                    label: AppStrings.currentVolunteering,
                    child: GestureDetector(
                      onTap: () => context.go(kTasks),
                      child: Text(
                        activeSession.task?.title ??
                            activeSession.task?.place?.name ??
                            'الحملة الحالية',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],

                // ─── الحملات المنتهية ───
                if (history.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _SectionTitle(title: 'الحملات المنتهية'),
                  const SizedBox(height: 10),
                  ...history.map(
                    (s) => SessionHistoryItem(
                      session: s,
                      onTap: () =>
                          context.push('/profile/history/${s.id}'),
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 24),
                  _SectionTitle(title: 'الحملات المنتهية'),
                  const SizedBox(height: 10),
                  const EmptyState(message: 'لا توجد حملات منتهية بعد'),
                ],

                // ─── معلومات (expandable) ───
                const SizedBox(height: 20),
                _ExpandableInfoCard(
                  volunteer: volunteer,
                  expanded: _infoExpanded,
                  onToggle: () =>
                      setState(() => _infoExpanded = !_infoExpanded),
                ),

              ]),
            ),
          ),
        ],
      ),
    );
  }

}

// ─── Labeled card (border with floating label) ───────────────────────────────
class _LabeledCard extends StatelessWidget {
  final String label;
  final Widget child;

  const _LabeledCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.brand.withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: child,
        ),
        // Floating label on top-right of border
        Positioned(
          top: 2,
          right: 14,
          child: Container(
            color: AppColors.bgApp,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textMuted,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Single stat row ─────────────────────────────────────────────────────────
class _StatRow extends StatelessWidget {
  final String value;
  final String label;

  const _StatRow({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecond),
        ),
        const SizedBox(width: 6),
        Text(
          value,
          style: AppTextStyles.titleMedium,
        ),
      ],
    );
  }
}

// ─── Section title ────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(title, style: AppTextStyles.titleMedium),
    );
  }
}

// ─── Expandable معلومات card ──────────────────────────────────────────────────
class _ExpandableInfoCard extends StatelessWidget {
  final VolunteerModel volunteer;
  final bool expanded;
  final VoidCallback onToggle;

  const _ExpandableInfoCard({
    required this.volunteer,
    required this.expanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          // Header row
          GestureDetector(
            onTap: onToggle,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.textMuted,
                  ),
                  Text(
                    AppStrings.information,
                    style: AppTextStyles.bodyMedium
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          // Expandable content
          if (expanded) ...[
            const Divider(height: 1, color: AppColors.bgApp),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                children: [
                  if (volunteer.governorate != null)
                    _InfoRow(
                        label: AppStrings.governorate,
                        value: volunteer.governorate!),
                  if (volunteer.area != null)
                    _InfoRow(label: AppStrings.area, value: volunteer.area!),
                  if (volunteer.educationalLevel != null)
                    _InfoRow(
                        label: AppStrings.educationalLevel,
                        value: volunteer.educationalLevel!),
                  _InfoRow(
                    label: AppStrings.hasCar,
                    value: volunteer.hasCar ? 'نعم' : 'لا',
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecond,
              )),
          Text(label,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
              )),
        ],
      ),
    );
  }
}
