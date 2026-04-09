import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/date_utils.dart';
import '../../../data/models/place_model.dart';
import '../../../providers/task_provider.dart';
import '../../common/error_retry_view.dart';
import '../../common/loading_skeleton.dart';

class TaskDetailPage extends ConsumerWidget {
  final String id;

  const TaskDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskDetailProvider(id));

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: taskAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, _) => ErrorRetryView(
          message: error.toString(),
          onRetry: () => ref.invalidate(taskDetailProvider(id)),
        ),
        data: (task) {
          final place = task.place;
          return Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _TopBar(title: 'تفاصيل'),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              task.title ?? place?.name ?? '',
                              style: AppTextStyles.displayMedium,
                              textAlign: TextAlign.right,
                            ),
                            const SizedBox(height: 16),
                            // Image + place chip
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: _buildImage(place?.imageKey),
                                  ),
                                ),
                                if (place != null)
                                  Positioned(
                                    bottom: 10,
                                    right: 10,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.92),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        place.name,
                                        style: AppTextStyles.bodyMedium.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // Time
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '${AppDateUtils.formatTime(task.startTime)} - ${AppDateUtils.formatTime(task.endTime)}',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textSecond,
                                  ),
                                  textDirection: TextDirection.ltr,
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.access_time,
                                    size: 18, color: AppColors.textMuted),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Description
                            if (task.description != null &&
                                task.description!.isNotEmpty) ...[
                              Text(
                                task.description!,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textSecond,
                                  height: 1.7,
                                ),
                                textAlign: TextAlign.right,
                              ),
                              const SizedBox(height: 20),
                            ],
                            // Location pin
                            if (place != null)
                              Center(
                                child: GestureDetector(
                                  onTap: () => _openMaps(place),
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 64,
                                        height: 64,
                                        decoration: BoxDecoration(
                                          color: AppColors.brand
                                              .withValues(alpha: 0.12),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.location_on_outlined,
                                          color: AppColors.brand,
                                          size: 32,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'عرض على الخريطة',
                                        style: AppTextStyles.caption.copyWith(
                                          color: AppColors.brand,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom CTA
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => context.push('/tasks/$id/rules'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brand,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'شارك',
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

  Future<void> _openMaps(PlaceModel place) async {
    final url = place.addressLink ??
        'https://www.google.com/maps/search/?api=1&query=${place.lat},${place.lng}';
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  Widget _buildImage(String? imageKey) {
    if (imageKey != null && imageKey.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: imageKey,
        fit: BoxFit.cover,
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    }
    return _placeholder();
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.brand.withValues(alpha: 0.15),
      child: const Center(
        child:
            Icon(Icons.location_city_outlined, color: AppColors.brand, size: 48),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String title;
  const _TopBar({required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 40),
            Text(title, style: AppTextStyles.titleLarge),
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
                child: const Icon(Icons.chevron_right, color: AppColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
