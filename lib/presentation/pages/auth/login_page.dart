import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/validators.dart';
import '../../../providers/auth_provider.dart';
import '../../forms/phone_input_field.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phoneController = useTextEditingController();
    final phoneError = useState<String?>(null);
    final isLoading = useState(false);

    Future<void> handleLogin() async {
      final phone = phoneController.text.trim();
      final error = Validators.validatePhone(phone);
      phoneError.value = error;
      if (error != null) return;

      isLoading.value = true;
      try {
        final authRepo = ref.read(authRepositoryProvider);
        final result = await authRepo.login(phone);
        final data = result['data'] as Map<String, dynamic>;
        final otpSessionToken = data['otpSessionToken'] as String;

        // Save OTP session token
        final authService = ref.read(authServiceProvider);
        await authService.saveOtpSessionToken(otpSessionToken);

        if (context.mounted) {
          context.push(kOtp, extra: {'phone': phone});
        }
      } catch (e) {
        phoneError.value = 'حدث خطأ، حاول مرة أخرى';
      } finally {
        isLoading.value = false;
      }
    }

    return Scaffold(
      body: Column(
        children: [
          // Top section with logo
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFD4B896),
                    Color(0xFFC8A882),
                    AppColors.bgApp,
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Organization logo placeholder
                    Icon(
                      Icons.volunteer_activism,
                      size: 64,
                      color: AppColors.statusWait,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'صندوق مكافحة\nوعلاج الادمان\nوالتعاطي',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom card section
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Welcome title
                    Text(
                      'اهلا بك',
                      style: AppTextStyles.displayLarge,
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 8),

                    // Subtitle
                    Text(
                      'تطبيق خاص بالمتطوعين في منظمة\nلنشر الوعي عن الادمان',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecond,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 32),

                    // Phone input
                    PhoneInputField(
                      controller: phoneController,
                      errorText: phoneError.value,
                      onChanged: (_) => phoneError.value = null,
                    ),
                    const SizedBox(height: 24),

                    // Confirm button
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading.value ? null : handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brand,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading.value
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'تأكيد',
                                style: AppTextStyles.button.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Register link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // Navigate to registration / apply page
                            context.go(kApply);
                          },
                          child: Text(
                            'سجّل الآن',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'ليس لديك حساب؟',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecond,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Divider with "او"
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.textMuted.withValues(alpha: 0.3),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '- او -',
                            style: AppTextStyles.caption,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.textMuted.withValues(alpha: 0.3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Social login buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SocialButton(
                          icon: Icons.facebook,
                          color: const Color(0xFF1877F2),
                          onTap: () {
                            // TODO: Facebook login
                          },
                        ),
                        const SizedBox(width: 20),
                        _SocialButton(
                          icon: Icons.g_mobiledata,
                          color: const Color(0xFFDB4437),
                          onTap: () {
                            // TODO: Google login
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.textMuted.withValues(alpha: 0.2),
          ),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}
