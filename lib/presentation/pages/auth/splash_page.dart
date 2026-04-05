import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/auth_provider.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final authService = ref.read(authServiceProvider);

    // Fast-path: no token at all → go to login immediately
    final token = await authService.getAccessToken();
    if (!mounted) return;
    if (token == null) {
      context.go(kLogin);
      return;
    }

    // Validate session via the dedicated check-token endpoint.
    // If the access token is expired, RefreshInterceptor silently refreshes
    // and retries. If both tokens are expired the call throws.
    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.checkToken();
      if (!mounted) return;

      final status = await authService.getApplicationStatus();
      if (!mounted) return;
      _navigateByStatus(status);
    } catch (_) {
      // Session could not be restored (refresh also failed) → force login
      await authService.clearAll();
      if (!mounted) return;
      context.go(kLogin);
    }
  }

  void _navigateByStatus(String? status) {
    switch (status) {
      case 'approved':
        context.go(kHome);
      case 'pending':
        context.go(kPending);
      case 'rejected':
        context.go(kRejected);
      case 'banned':
        context.go(kBanned);
      default:
        context.go(kApply);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: Center(
        child: Text(
          AppStrings.appName,
          style: AppTextStyles.displayLarge.copyWith(color: AppColors.brand),
        ),
      ),
    );
  }
}