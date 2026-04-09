import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/models/task_model.dart';

class MapPlaceBottomSheet extends StatelessWidget {
  final TaskModel task;

  const MapPlaceBottomSheet({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final place = task.place;
    final title = task.title ?? place?.name ?? 'حملة تطوعية';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textMuted.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Campaign title
          Text(
            title,
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 6),

          // Place name + type
          if (place != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (place.type != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.brand.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      place.type!,
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.brand,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    place.name,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecond,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            if (place.address != null) ...[
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  place.address!,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textMuted,
                  ),
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ],
          const SizedBox(height: 8),

          // Time info
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${_formatTime(task.startTime)} - ${_formatTime(task.endTime)}',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecond,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.schedule, size: 14, color: AppColors.textMuted),
            ],
          ),

          // Status chip
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.statusOpen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'مفتوح',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.statusOpen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Buttons row
          Row(
            children: [
              // Google Maps button
              if (place != null)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _openMaps(place.lat, place.lng,
                        addressLink: place.addressLink),
                    icon: const Icon(Icons.directions,
                        size: 16, color: AppColors.brand),
                    label: Text(
                      'الذهاب',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.brand,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.brand),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              const SizedBox(width: 10),
              // Task detail button
              Expanded(
                child: ElevatedButton(
                  onPressed: () => context.push('/tasks/${task.id}'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brand,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    elevation: 0,
                  ),
                  child: Text(
                    'تفاصيل',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _openMaps(double lat, double lng,
      {String? addressLink}) async {
    final url = addressLink ??
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
}
