import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../data/models/session_model.dart';
import '../../../providers/session_provider.dart';
import '../../common/error_retry_view.dart';
import '../../common/loading_skeleton.dart';

class ActiveSessionPage extends ConsumerWidget {
  const ActiveSessionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(activeSessionProvider);

    return sessionAsync.when(
      loading: () => const Scaffold(body: LoadingSkeleton()),
      error: (error, _) => Scaffold(
        body: ErrorRetryView(
          message: error.toString(),
          onRetry: () => ref.invalidate(activeSessionProvider),
        ),
      ),
      data: (session) {
        if (session == null) {
          return const Scaffold(body: LoadingSkeleton());
        }
        return _ActiveSessionView(session: session);
      },
    );
  }
}

class _ActiveSessionView extends ConsumerStatefulWidget {
  final SessionModel session;

  const _ActiveSessionView({required this.session});

  @override
  ConsumerState<_ActiveSessionView> createState() => _ActiveSessionViewState();
}

class _ActiveSessionViewState extends ConsumerState<_ActiveSessionView> {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  bool _placeExpanded = false;
  bool _isLeaving = false;

  @override
  void initState() {
    super.initState();
    _computeRemaining();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) _computeRemaining();
    });
  }

  void _computeRemaining() {
    final endTime = widget.session.task?.endTime;
    if (endTime != null) {
      final diff = endTime.difference(DateTime.now());
      setState(() => _remaining = diff.isNegative ? Duration.zero : diff);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatRemaining(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0 && m > 0) return 'بقالك $h ساعة و $m دقيقة شغال';
    if (h > 0) return 'بقالك $h ساعة شغال';
    return 'بقالك $m دقيقة شغال';
  }

  Future<void> _onLeave() async {
    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _LeaveReasonDialog(),
    );

    if (reason == null || !mounted) return;

    setState(() => _isLeaving = true);

    try {
      final repo = ref.read(sessionRepositoryProvider);
      await repo.leaveSession(widget.session.id, reason);
      if (mounted) {
        context.go('/feedback', extra: {'sessionId': widget.session.id});
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLeaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: AppColors.redCTA,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.session.task;
    final place = task?.place;
    final isActive = widget.session.status == 'ACTIVE';

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Rules chip
                          GestureDetector(
                            onTap: () => context.push(kRules),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.brand.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.gavel_outlined,
                                      size: 14, color: AppColors.brand),
                                  const SizedBox(width: 4),
                                  Text(
                                    'القوانين',
                                    style: AppTextStyles.caption.copyWith(
                                      color: AppColors.brand,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // GPS status badge
                          _GpsStatusBadge(isActive: isActive),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Campaign title
                        Text(
                          task?.title ?? place?.name ?? 'الحملة الحالية',
                          style: AppTextStyles.titleLarge,
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 12),
                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: _buildImage(place?.imageKey),
                          ),
                        ),
                        const SizedBox(height: 14),
                        // Countdown
                        if (_remaining > Duration.zero)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: AppColors.statusWait.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  _formatRemaining(_remaining),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.statusWait,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.timer_outlined,
                                    size: 18, color: AppColors.statusWait),
                              ],
                            ),
                          ),
                        const SizedBox(height: 14),
                        // Place details expandable
                        if (place != null) ...[
                          GestureDetector(
                            onTap: () => setState(
                                () => _placeExpanded = !_placeExpanded),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.bgCard,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    _placeExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: AppColors.textMuted,
                                  ),
                                  Text(
                                    'تفاصيل عن المكان',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (_placeExpanded) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.bgCard,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                place.description ?? place.name,
                                style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textSecond, height: 1.6),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ],
                          const SizedBox(height: 14),
                        ],
                        // Description / tasks
                        if (task?.description != null &&
                            task!.description!.isNotEmpty) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: AppColors.bgCard,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('المهام المطلوبه',
                                    style: AppTextStyles.bodyMedium
                                        .copyWith(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 8),
                                ...task.description!
                                    .split('\n')
                                    .map((e) => e.trim())
                                    .where((e) => e.isNotEmpty)
                                    .map(
                                      (line) => Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 4, right: 4),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                line,
                                                style: AppTextStyles.bodyMedium
                                                    .copyWith(
                                                        color: AppColors
                                                            .textSecond),
                                                textAlign: TextAlign.right,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            const Padding(
                                              padding: EdgeInsets.only(top: 6),
                                              child: Icon(Icons.circle,
                                                  size: 6,
                                                  color: AppColors.brand),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        // Location pin
                        if (place != null)
                          Center(
                            child: GestureDetector(
                              onTap: () => _openMaps(place.lat, place.lng,
                                  addressLink: place.addressLink),
                              child: Column(
                                children: [
                                  Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.brand.withValues(alpha: 0.12),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                        Icons.location_on_outlined,
                                        color: AppColors.brand,
                                        size: 32),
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
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // End session button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLeaving ? null : _onLeave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redCTA,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.redCTA.withValues(alpha: 0.6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isLeaving
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2.5),
                      )
                    : const Text(
                        'انهاء المهمه',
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
      ),
    );
  }

  Future<void> _openMaps(double lat, double lng, {String? addressLink}) async {
    final url = addressLink ??
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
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
        child: Icon(Icons.location_city_outlined, color: AppColors.brand, size: 48),
      ),
    );
  }
}

class _LeaveReasonDialog extends StatefulWidget {
  @override
  State<_LeaveReasonDialog> createState() => _LeaveReasonDialogState();
}

class _LeaveReasonDialogState extends State<_LeaveReasonDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('سبب المغادرة', textAlign: TextAlign.right),
      content: TextField(
        controller: _controller,
        textAlign: TextAlign.right,
        textDirection: TextDirection.rtl,
        maxLines: 3,
        decoration: const InputDecoration(
          hintText: 'اكتب سبب المغادرة...',
          border: OutlineInputBorder(),
        ),
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) Navigator.pop(context, text);
          },
          child: Text('تأكيد',
              style: TextStyle(color: AppColors.redCTA)),
        ),
      ],
    );
  }
}

class _GpsStatusBadge extends StatelessWidget {
  final bool isActive;
  const _GpsStatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: (isActive ? AppColors.statusOpen : AppColors.statusWait)
            .withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isActive ? 'موجود فالمكان' : 'مش موجود',
            style: AppTextStyles.caption.copyWith(
              color: isActive ? AppColors.statusOpen : AppColors.statusWait,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            isActive ? Icons.location_on : Icons.location_off,
            size: 14,
            color: isActive ? AppColors.statusOpen : AppColors.statusWait,
          ),
        ],
      ),
    );
  }
}
