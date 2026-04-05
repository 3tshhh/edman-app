import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/enums/app_enums.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/auth_provider.dart';

const _educationalLevels = [
  'ثانوي',
  'بكالوريوس',
  'لا يوجد',
];

class ApplyDetailsPage extends HookConsumerWidget {
  final String fullName;
  final String nationalId;

  const ApplyDetailsPage({
    super.key,
    required this.fullName,
    required this.nationalId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedGovernorate = useState<Governorate?>(null);
    final selectedArea = useState<Area?>(null);
    final selectedEducation = useState<String?>(null);
    final hasCar = useState(false);
    final isLoading = useState(false);
    final errorText = useState<String?>(null);

    // Available areas based on selected governorate
    final availableAreas = selectedGovernorate.value != null
        ? Area.forGovernorate(selectedGovernorate.value!)
        : <Area>[];

    Future<void> handleSubmit() async {
      if (selectedGovernorate.value == null) {
        errorText.value = 'برجاء اختيار المحافظة';
        return;
      }
      if (selectedArea.value == null) {
        errorText.value = 'برجاء اختيار المنطقة';
        return;
      }
      if (selectedEducation.value == null) {
        errorText.value = 'برجاء اختيار المستوى التعليمي';
        return;
      }

      if (isLoading.value) return;
      isLoading.value = true;
      errorText.value = null;

      try {
        final volunteerRepo = ref.read(volunteerRepositoryProvider);
        await volunteerRepo.apply(
          fullName: fullName,
          nationalId: nationalId,
          nationalIdPhotoKey: '',
          governorate: selectedGovernorate.value!.label,
          area: selectedArea.value!.label,
          educationalLevel: selectedEducation.value!,
          hasCar: hasCar.value,
        );

        // Save application status as pending
        final authService = ref.read(authServiceProvider);
        await authService.saveApplicationStatus('pending');

        if (!context.mounted) return;
        context.go(kPending);
      } catch (e) {
        if (e is AppException) {
          errorText.value = e.message;
        } else {
          errorText.value = 'حدث خطأ، حاول مرة أخرى';
        }
        isLoading.value = false;
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top bar with brand color
          Container(
            width: double.infinity,
            color: AppColors.brand,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'البيانات',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Form content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  // Governorate dropdown
                  _buildEnumDropdown<Governorate>(
                    label: 'المحافظة',
                    value: selectedGovernorate.value,
                    items: Governorate.values,
                    labelOf: (g) => g.label,
                    onChanged: (v) {
                      selectedGovernorate.value = v;
                      selectedArea.value = null; // reset area
                      errorText.value = null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Area dropdown
                  _buildEnumDropdown<Area>(
                    label: 'المنطقة',
                    value: selectedArea.value,
                    items: availableAreas,
                    labelOf: (a) => a.label,
                    onChanged: selectedGovernorate.value != null
                        ? (v) {
                            selectedArea.value = v;
                            errorText.value = null;
                          }
                        : null,
                  ),

                  const SizedBox(height: 20),

                  // Educational level dropdown
                  _buildStringDropdown(
                    label: 'المستوى التعليمي',
                    value: selectedEducation.value,
                    items: _educationalLevels,
                    onChanged: (v) {
                      selectedEducation.value = v;
                      errorText.value = null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Has car checkbox
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'معاك عربية؟',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: hasCar.value,
                          onChanged: (v) => hasCar.value = v ?? false,
                          activeColor: AppColors.brand,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          side: BorderSide(color: AppColors.textMuted),
                        ),
                      ),
                    ],
                  ),

                  // Error text
                  if (errorText.value != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      errorText.value!,
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.redCTA,
                      ),
                    ),
                  ],

                  const Spacer(),

                  // Submit button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading.value ? null : handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brand,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              AppColors.brand.withValues(alpha: 0.5),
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
                                style:
                                    AppTextStyles.button.copyWith(fontSize: 18),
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
    );
  }

  InputDecoration _dropdownDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.textSecond,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            BorderSide(color: AppColors.textMuted.withValues(alpha: 0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.brand),
      ),
    );
  }

  Widget _buildEnumDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required String Function(T) labelOf,
    required ValueChanged<T?>? onChanged,
  }) {
    return InputDecorator(
      decoration: _dropdownDecoration(label),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: AppColors.textMuted),
          hint: const SizedBox.shrink(),
          style: AppTextStyles.bodyLarge,
          items: items
              .map((item) => DropdownMenuItem<T>(
                    value: item,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(labelOf(item)),
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildStringDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return InputDecorator(
      decoration: _dropdownDecoration(label),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: AppColors.textMuted),
          hint: const SizedBox.shrink(),
          style: AppTextStyles.bodyLarge,
          items: items
              .map((item) => DropdownMenuItem(
                    value: item,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(item),
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}