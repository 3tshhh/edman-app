class Validators {
  Validators._();

  static final _egyptPhoneRegex = RegExp(r'^01[0125]\d{8}$');
  static final _nationalIdRegex = RegExp(r'^\d{14}$');

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    if (!_egyptPhoneRegex.hasMatch(value)) {
      return 'رقم هاتف غير صحيح';
    }
    return null;
  }

  static String? validateNationalId(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرقم القومي مطلوب';
    }
    if (!_nationalIdRegex.hasMatch(value)) {
      return 'الرقم القومي يجب أن يكون 14 رقم';
    }
    return null;
  }

  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    return null;
  }

  static String? validateOtp(String? value) {
    if (value == null || value.length != 6) {
      return 'الرمز يجب أن يكون 6 أرقام';
    }
    return null;
  }
}