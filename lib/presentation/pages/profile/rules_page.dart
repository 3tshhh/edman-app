import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/terms_content.dart';

class RulesPage extends StatelessWidget {
  final bool requireConfirm;

  const RulesPage({super.key, this.requireConfirm = false});

  @override
  Widget build(BuildContext context) {
    final paragraphs = TermsContent.body
        .split('\n\n')
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.brand,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: Text(
              TermsContent.title,
              style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
            ),
          ),
          // Content
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final text = paragraphs[index];
                  final isHeading = text.startsWith('أولاً') ||
                      text.startsWith('ثانياً') ||
                      text.startsWith('ثالثاً') ||
                      text.startsWith('رابعاً') ||
                      text.startsWith('خامساً') ||
                      text == TermsContent.body.split('\n\n').first.trim();

                  if (isHeading) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        text,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                    );
                  }

                  // Bullet list paragraph
                  final lines = text.split('\n');
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: lines.map((line) {
                        final isBullet = line.trimLeft().startsWith('-');
                        final content =
                            isBullet ? line.trimLeft().substring(1).trim() : line;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Text(
                                  content,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textSecond,
                                    height: 1.7,
                                  ),
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                              if (isBullet) ...[
                                const SizedBox(width: 8),
                                const Padding(
                                  padding: EdgeInsets.only(top: 8),
                                  child: Icon(Icons.circle,
                                      size: 6, color: AppColors.brand),
                                ),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
                childCount: paragraphs.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
