import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

// Mock leaderboard data
class _LeaderEntry {
  final String name;
  final int hours;
  const _LeaderEntry(this.name, this.hours);
}

const _mockLeaderboard = <_LeaderEntry>[
  _LeaderEntry('إسراء وائل الشناوي', 150),
  _LeaderEntry('عادل نور الحسيني', 149),
  _LeaderEntry('عبير رضا مصطفى', 145),
  _LeaderEntry('رحمة توفيق العطار', 143),
  _LeaderEntry('مازن طاهر الحلبي', 142),
  _LeaderEntry('محمود إبراهيم الدريني', 139),
  _LeaderEntry('عبد الرحمن كمال مرسي', 136),
  _LeaderEntry('فراس نبيل القاضي', 133),
  _LeaderEntry('عبد الله سعد الحارثي', 132),
  _LeaderEntry('نور هاني السيد', 129),
];

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final maxHours = _mockLeaderboard.first.hours;

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.brand,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: Text(
              AppStrings.leaderboard,
              style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Section title
                Text(
                  'Top 10 Volunteers By Hours',
                  style: AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textDirection: TextDirection.ltr,
                ),
                const SizedBox(height: 24),
                // Bar chart entries
                ..._mockLeaderboard.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  final ratio = item.hours / maxHours;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        // Name (right-aligned, RTL)
                        SizedBox(
                          width: 140,
                          child: Text(
                            item.name,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: index < 3
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Bar + hours value
                        Expanded(
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return Row(
                                children: [
                                  // Bar
                                  Container(
                                    height: 28,
                                    width: constraints.maxWidth * ratio * 0.82,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF4A1A1A),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Hours number
                                  Text(
                                    '${item.hours}',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
