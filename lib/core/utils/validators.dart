abstract final class Validators {
  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final _phoneRegex = RegExp(r'^\+?[\d\s-]{7,15}$');

  static String? notEmpty(String? value, [String fieldName = 'Field']) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? email(String? value) {
    final emptyCheck = notEmpty(value, 'Email');
    if (emptyCheck != null) return emptyCheck;
    if (!_emailRegex.hasMatch(value!)) return 'Enter a valid email address';
    return null;
  }

  static String? phone(String? value) {
    final emptyCheck = notEmpty(value, 'Phone number');
    if (emptyCheck != null) return emptyCheck;
    if (!_phoneRegex.hasMatch(value!)) return 'Enter a valid phone number';
    return null;
  }
}
