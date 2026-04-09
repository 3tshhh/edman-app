import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/auth_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              'الإعدادات',
              style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _SettingsTile(
                  icon: Icons.gavel_outlined,
                  label: AppStrings.termsAndConditions,
                  onTap: () => context.push(kRules),
                ),
                _SettingsTile(
                  icon: Icons.leaderboard_outlined,
                  label: AppStrings.leaderboard,
                  onTap: () => context.push(kLeaderboard),
                ),
                _SettingsTile(
                  icon: Icons.phone_outlined,
                  label: AppStrings.changePhone,
                  onTap: () => context.push(kChangePhone),
                ),
                _SettingsTile(
                  icon: Icons.info_outline,
                  label: AppStrings.about,
                  onTap: () => context.push(kAbout),
                ),
                _SettingsTile(
                  icon: Icons.support_agent_outlined,
                  label: AppStrings.hotline,
                  onTap: () async {
                    try {
                      await launchUrl(Uri.parse('tel:16023'));
                    } catch (_) {}
                  },
                ),

                // Logout
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _logout(context, ref),
                    icon: const Icon(Icons.logout,
                        color: AppColors.redCTA, size: 18),
                    label: Text(
                      AppStrings.logout,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.redCTA,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.redCTA),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ]),
            ),
          ),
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

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SettingsTile(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            const Spacer(),
            Text(label, style: AppTextStyles.bodyMedium),
            const SizedBox(width: 10),
            Icon(icon, size: 18, color: AppColors.brand),
          ],
        ),
      ),
    );
  }
}
