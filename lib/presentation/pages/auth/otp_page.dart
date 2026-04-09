import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/auth_provider.dart';
import '../../forms/otp_input_row.dart';

class OtpPage extends HookConsumerWidget {
  final String phone;

  const OtpPage({super.key, required this.phone});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otpController = useTextEditingController();
    final isLoading = useState(false);
    final errorText = useState<String?>(null);
    final isResending = useState(false);

    // Listen to OTP changes for auto-submit
    useEffect(() {
      void listener() {
        errorText.value = null;
        if (otpController.text.length == 4 && !isLoading.value) {
          _verifyOtp(
            context: context,
            ref: ref,
            code: otpController.text,
            isLoading: isLoading,
            errorText: errorText,
          );
        }
      }

      otpController.addListener(listener);
      return () => otpController.removeListener(listener);
    }, [otpController]);

    // Format phone for display
    final displayPhone = '(+20)$phone';

    return Scaffold(
      body: Column(
        children: [
          // Top section with background image placeholder
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF8B9D7A),
                    Color(0xFFA8B89A),
                    AppColors.bgApp,
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Center(
                  child: Icon(
                    Icons.groups_outlined,
                    size: 80,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),
          ),

          // Bottom card section
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(24, 32, 24, 0),
                              child: Column(
                                children: [
                                  Text(
                                    'الرقم السري المتغير',
                                    style:
                                        AppTextStyles.displayMedium.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'برجاء إدخال رمز التحقق المرسل إلي  $displayPhone',
                                    style:
                                        AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.textSecond,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 28),
                                  OtpInputRow(
                                    controller: otpController,
                                    length: 4,
                                  ),
                                  if (errorText.value != null) ...[
                                    const SizedBox(height: 12),
                                    Text(
                                      errorText.value!,
                                      style:
                                          AppTextStyles.caption.copyWith(
                                        color: AppColors.redCTA,
                                      ),
                                    ),
                                  ],
                                  if (isLoading.value) ...[
                                    const SizedBox(height: 16),
                                    const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: AppColors.brand,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 20),
                                  GestureDetector(
                                    onTap: isResending.value
                                        ? null
                                        : () => _resendOtp(
                                              ref: ref,
                                              isResending: isResending,
                                            ),
                                    child: Text(
                                      isResending.value
                                          ? 'جاري الإرسال...'
                                          : 'إعادة إرسال الرمز؟',
                                      style:
                                          AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.statusWait,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            _NumberPad(
                              onDigit: (digit) {
                                if (otpController.text.length < 4) {
                                  otpController.text += digit;
                                  otpController.selection =
                                      TextSelection.fromPosition(
                                    TextPosition(
                                        offset: otpController.text.length),
                                  );
                                }
                              },
                              onDelete: () {
                                if (otpController.text.isNotEmpty) {
                                  otpController.text =
                                      otpController.text.substring(
                                          0,
                                          otpController.text.length - 1);
                                  otpController.selection =
                                      TextSelection.fromPosition(
                                    TextPosition(
                                        offset: otpController.text.length),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _verifyOtp({
    required BuildContext context,
    required WidgetRef ref,
    required String code,
    required ValueNotifier<bool> isLoading,
    required ValueNotifier<String?> errorText,
  }) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final authService = ref.read(authServiceProvider);
      final otpSessionToken = await authService.getOtpSessionToken();

      if (otpSessionToken == null) {
        errorText.value = 'انتهت الجلسة، حاول تسجيل الدخول مرة أخرى';
        isLoading.value = false;
        return;
      }

      final authRepo = ref.read(authRepositoryProvider);
      final result = await authRepo.verifyOtp(code, otpSessionToken);
      final data = result['data'] as Map<String, dynamic>;

      debugPrint('OTP verify response data: $data');

      // Save tokens
      final isNewUser = data['isNewUser'] as bool? ?? false;
      final status = data['applicationStatus'] as String?;

      await authService.saveAuthTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
        applicationStatus: status ?? (isNewUser ? '' : 'approved'),
      );

      if (!context.mounted) return;

      // New user with no application → go to apply form
      if (isNewUser && status == null) {
        context.go(kApply);
        return;
      }

      // Navigate based on application status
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
    } catch (e, st) {
      debugPrint('OTP verify error: $e');
      debugPrint('Stack: $st');
      errorText.value = 'رمز التحقق غير صحيح';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _resendOtp({
    required WidgetRef ref,
    required ValueNotifier<bool> isResending,
  }) async {
    if (isResending.value) return;
    isResending.value = true;
    try {
      final authService = ref.read(authServiceProvider);
      final otpSessionToken = await authService.getOtpSessionToken();
      if (otpSessionToken == null) return;

      final authRepo = ref.read(authRepositoryProvider);
      final result = await authRepo.resendOtp(otpSessionToken);

      // Update session token if a new one is returned
      final data = result['data'] as Map<String, dynamic>?;
      if (data != null && data.containsKey('otpSessionToken')) {
        await authService.saveOtpSessionToken(
          data['otpSessionToken'] as String,
        );
      }
    } catch (_) {
      // Silently fail resend
    } finally {
      isResending.value = false;
    }
  }
}

class _NumberPad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;

  const _NumberPad({
    required this.onDigit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
        child: Column(
          children: [
            _buildRow(['1', '2', '3']),
            _buildRow(['4', '5', '6']),
            _buildRow(['7', '8', '9']),
            _buildLastRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<String> digits) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: digits.map((d) => _DigitButton(digit: d, onTap: onDigit)).toList(),
      ),
    );
  }

  Widget _buildLastRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Empty space
          const SizedBox(width: 72, height: 56),
          // Zero
          _DigitButton(digit: '0', onTap: onDigit),
          // Delete
          SizedBox(
            width: 72,
            height: 56,
            child: InkWell(
              onTap: onDelete,
              borderRadius: BorderRadius.circular(8),
              child: const Center(
                child: Icon(
                  Icons.backspace_outlined,
                  size: 24,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DigitButton extends StatelessWidget {
  final String digit;
  final ValueChanged<String> onTap;

  const _DigitButton({required this.digit, required this.onTap});

  static const _letters = {
    '2': 'abc',
    '3': 'def',
    '4': 'ghi',
    '5': 'jkl',
    '6': 'mno',
    '7': 'pqrs',
    '8': 'tuv',
    '9': 'wxyz',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 56,
      child: InkWell(
        onTap: () => onTap(digit),
        borderRadius: BorderRadius.circular(8),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                digit,
                style: AppTextStyles.titleLarge.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (_letters.containsKey(digit))
                Text(
                  _letters[digit]!,
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 10,
                    color: AppColors.textMuted,
                    letterSpacing: 1.5,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
