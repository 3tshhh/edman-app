import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/date_utils.dart';
import '../../data/models/session_model.dart';

class SessionHistoryItem extends StatelessWidget {
  final SessionModel session;
  final VoidCallback? onTap;

  const SessionHistoryItem({super.key, required this.session, this.onTap});

  String get _statusLabel {
    switch (session.status.toLowerCase()) {
      case 'completed':
        return 'مكتملة';
      case 'leftearly':
      case 'left_early':
        return 'غادر مبكراً';
      case 'abandoned':
        return 'ملغاة';
      default:
        return session.status;
    }
  }

  Color get _statusColor {
    switch (session.status.toLowerCase()) {
      case 'completed':
        return AppColors.statusOpen;
      case 'leftearly':
      case 'left_early':
        return AppColors.statusWait;
      default:
        return AppColors.statusClosed;
    }
  }

  String get _duration {
    final start = session.startedAt;
    final end = session.endedAt;
    if (start == null || end == null) return '';
    return AppDateUtils.formatDuration(end.difference(start));
  }

  @override
  Widget build(BuildContext context) {
    final title =
        session.task?.title ?? session.task?.place?.name ?? 'حملة تطوعية';
    final date = session.enrolledAt ?? session.createdAt;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
        child: Row(
          children: [
            // Status color bar
            Container(
              width: 4,
              height: 44,
              decoration: BoxDecoration(
                color: _statusColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium
                        .copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (_duration.isNotEmpty) ...[
                        Text(_duration, style: AppTextStyles.caption),
                        const SizedBox(width: 8),
                        Container(
                          width: 3,
                          height: 3,
                          decoration: const BoxDecoration(
                            color: AppColors.textMuted,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (date != null)
                        Text(
                          AppDateUtils.formatDate(date),
                          style: AppTextStyles.caption,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Status badge
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _statusLabel,
                style: AppTextStyles.caption.copyWith(
                  color: _statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
