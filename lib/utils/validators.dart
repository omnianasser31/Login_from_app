class Validators {
  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'من فضلك ادخل الاسم';
    if (v.length < 3) return 'الاسم لازم يكون 3 حروف على الأقل';
    if (!RegExp(r'^[A-Za-z\u0621-\u064A ]+$').hasMatch(v)) {
      return 'الاسم لازم يكون حروف فقط';
    }
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'من فضلك ادخل الإيميل';
    if (!RegExp(r'^[\w.\-]+@([\w\-]+\.)+[\w\-]{2,}$').hasMatch(v)) {
      return 'الإيميل غير صحيح (مثال: name@mail.com)';
    }
    return null;
  }

  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'من فضلك ادخل رقم الموبايل';
    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(v)) {
      return 'رقم الموبايل لازم يكون 11 رقم ويبدأ بـ 01';
    }
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'من فضلك ادخل كلمة المرور';
    if (v.length < 8) return 'كلمة المرور لازم تكون 8 حروف على الأقل';
    if (!RegExp(r'[A-Za-z]').hasMatch(v)) {
      return 'كلمة المرور لازم تحتوي على حرف واحد على الأقل';
    }
    if (!RegExp(r'[0-9]').hasMatch(v)) {
      return 'كلمة المرور لازم تحتوي على رقم واحد على الأقل';
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) return 'من فضلك أكد كلمة المرور';
    if (value != original) return 'كلمة المرور غير متطابقة';
    return null;
  }

  /// للوجين: نتأكد إن الحقل مش فاضي بس.
  static String? required(String? value, String message) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }
}
