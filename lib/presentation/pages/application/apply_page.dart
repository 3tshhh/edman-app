import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/validators.dart';

class ApplyPage extends HookConsumerWidget {
  const ApplyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameController = useTextEditingController();
    final nationalIdController = useTextEditingController();
    final agreedToTerms = useState(false);
    final nameError = useState<String?>(null);
    final nationalIdError = useState<String?>(null);

    void handleNext() {
      // Validate
      final nError =
          Validators.validateRequired(nameController.text, fieldName: 'الاسم');
      final idError = Validators.validateNationalId(nationalIdController.text);
      nameError.value = nError;
      nationalIdError.value = idError;

      if (nError != null || idError != null) return;

      if (!agreedToTerms.value) return;

      // Navigate to details page with data
      context.push(kApplyDetails, extra: {
        'fullName': nameController.text.trim(),
        'nationalId': nationalIdController.text.trim(),
      });
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with back arrow
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () => context.go(kLogin),
                  child: const Icon(
                    Icons.chevron_right,
                    size: 32,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),

            // Title
            Text(
              'عرفنا بنفسك',
              style: AppTextStyles.displayMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 48),

            // Form fields
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Name field
                    _buildTextField(
                      controller: nameController,
                      label: 'الاسم',
                      hint: 'برجاء إدخال الاسم',
                      errorText: nameError.value,
                      onChanged: (_) => nameError.value = null,
                    ),

                    const SizedBox(height: 32),

                    // National ID field
                    _buildTextField(
                      controller: nationalIdController,
                      label: 'الرقم القومي',
                      hint: 'برجاء إدخال الرقم القومي',
                      errorText: nationalIdError.value,
                      keyboardType: TextInputType.number,
                      maxLength: 14,
                      onChanged: (_) => nationalIdError.value = null,
                    ),

                    const SizedBox(height: 16),

                    // Terms checkbox
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // Could open terms page
                          },
                          child: Text(
                            'الشروط و الاحكام',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.brand,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.brand,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'أوافق على',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textSecond,
                          ),
                        ),
                        const SizedBox(width: 4),
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: agreedToTerms.value,
                            onChanged: (v) => agreedToTerms.value = v ?? false,
                            activeColor: AppColors.brand,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            side: BorderSide(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Confirm button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 32),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed:
                              agreedToTerms.value ? handleNext : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brand,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                                AppColors.brand.withValues(alpha: 0.5),
                            disabledForegroundColor:
                                Colors.white.withValues(alpha: 0.7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'تأكيد',
                            style: AppTextStyles.button.copyWith(fontSize: 18),
                          ),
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
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    String? errorText,
    TextInputType? keyboardType,
    int? maxLength,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      keyboardType: keyboardType,
      maxLength: maxLength,
      onChanged: onChanged,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textSecond,
        ),
        hintText: hint,
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textMuted,
        ),
        errorText: errorText,
        counterText: '',
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.textMuted.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.brand),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.redCTA),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.redCTA),
        ),
      ),
    );
  }
}