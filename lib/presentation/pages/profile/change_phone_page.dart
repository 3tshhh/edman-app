import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/validators.dart';
import '../../../providers/auth_provider.dart';
import '../../forms/phone_input_field.dart';
import '../../forms/otp_input_row.dart';

class ChangePhonePage extends ConsumerStatefulWidget {
  const ChangePhonePage({super.key});

  @override
  ConsumerState<ChangePhonePage> createState() => _ChangePhonePageState();
}

class _ChangePhonePageState extends ConsumerState<ChangePhonePage> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  String? _phoneError;
  String? _otpError;
  bool _isSendingOtp = false;
  bool _isVerifying = false;
  bool _otpSent = false;
  String? _otpSessionToken;

  @override
  void initState() {
    super.initState();
    _otpController.addListener(_onOtpChanged);
  }

  @override
  void dispose() {
    _otpController.removeListener(_onOtpChanged);
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _onOtpChanged() {
    if (_otpError != null) setState(() => _otpError = null);
    if (_otpController.text.length == 4 && !_isVerifying) {
      _verifyOtp();
    }
  }

  Future<void> _sendOtp() async {
    final phone = _phoneController.text.trim();
    final error = Validators.validatePhone(phone);
    setState(() => _phoneError = error);
    if (error != null) return;

    setState(() => _isSendingOtp = true);
    try {
      final authRepo = ref.read(authRepositoryProvider);
      final result = await authRepo.sendChangePhoneOtp(phone);
      final data = result['data'] as Map<String, dynamic>;
      _otpSessionToken = data['otpSessionToken'] as String;

      setState(() {
        _otpSent = true;
        _isSendingOtp = false;
      });
    } catch (e) {
      String msg = 'حدث خطأ، حاول مرة أخرى';
      if (e is DioException && e.response?.data is Map) {
        msg = (e.response!.data as Map)['message']?.toString() ?? msg;
      }
      setState(() {
        _phoneError = msg;
        _isSendingOtp = false;
      });
    }
  }

  Future<void> _verifyOtp() async {
    if (_isVerifying || _otpSessionToken == null) return;
    setState(() => _isVerifying = true);

    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.verifyOtp(_otpController.text, _otpSessionToken!);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم تغيير رقم الهاتف بنجاح'),
          backgroundColor: AppColors.statusOpen,
        ),
      );
      context.pop();
    } catch (e) {
      String msg = 'رمز التحقق غير صحيح';
      if (e is DioException && e.response?.data is Map) {
        msg = (e.response!.data as Map)['message']?.toString() ?? msg;
      }
      setState(() {
        _otpError = msg;
        _isVerifying = false;
        _otpController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: Column(
        children: [
          // Top gradient section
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
                    const Icon(
                      Icons.phone_outlined,
                      size: 64,
                      color: AppColors.statusWait,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      AppStrings.changePhone,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom card section
          Expanded(
            flex: _otpSent ? 4 : 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
              ),
              child: _otpSent ? _buildOtpStep() : _buildPhoneStep(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'ادخال الرقم الجديد',
            style: AppTextStyles.displayLarge,
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          Text(
            'أدخل رقم الهاتف الجديد لتغيير رقمك الحالي',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecond,
              height: 1.6,
            ),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 32),

          // Phone input
          PhoneInputField(
            controller: _phoneController,
            errorText: _phoneError,
            onChanged: (_) {
              if (_phoneError != null) setState(() => _phoneError = null);
            },
          ),
          const SizedBox(height: 16),

          // Send OTP text button
          Center(
            child: TextButton(
              onPressed: _isSendingOtp ? null : _sendOtp,
              child: _isSendingOtp
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.brand,
                      ),
                    )
                  : Text(
                      'ارسال كود التحقق',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.brand,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpStep() {
    final displayPhone = '(+20)${_phoneController.text.trim()}';

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                    child: Column(
                      children: [
                        Text(
                          'الرقم السري المتغير',
                          style: AppTextStyles.displayMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'برجاء إدخال رمز التحقق المرسل إلي  $displayPhone',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecond,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 28),

                        // OTP input
                        OtpInputRow(
                          controller: _otpController,
                          length: 4,
                        ),

                        // Error text
                        if (_otpError != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            _otpError!,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.redCTA,
                            ),
                          ),
                        ],

                        // Loading indicator
                        if (_isVerifying) ...[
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

                        // Back to phone step
                        GestureDetector(
                          onTap: () => setState(() {
                            _otpSent = false;
                            _otpController.clear();
                            _otpError = null;
                          }),
                          child: Text(
                            'تغيير الرقم؟',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.statusWait,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Number pad
                  _NumberPad(
                    onDigit: (digit) {
                      if (_otpController.text.length < 4) {
                        _otpController.text += digit;
                        _otpController.selection = TextSelection.fromPosition(
                          TextPosition(offset: _otpController.text.length),
                        );
                      }
                    },
                    onDelete: () {
                      if (_otpController.text.isNotEmpty) {
                        _otpController.text = _otpController.text
                            .substring(0, _otpController.text.length - 1);
                        _otpController.selection = TextSelection.fromPosition(
                          TextPosition(offset: _otpController.text.length),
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
    );
  }
}

// ─── Number pad (same as OTP page) ──────────────────────────────────────────
class _NumberPad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;

  const _NumberPad({required this.onDigit, required this.onDelete});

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
        children:
            digits.map((d) => _DigitButton(digit: d, onTap: onDigit)).toList(),
      ),
    );
  }

  Widget _buildLastRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const SizedBox(width: 72, height: 56),
          _DigitButton(digit: '0', onTap: onDigit),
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
