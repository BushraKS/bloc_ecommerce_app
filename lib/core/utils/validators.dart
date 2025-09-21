class Validators {
  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email cannot be empty';
    final re = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return re.hasMatch(v) ? null : 'Enter valid email';
  }

  static String? password(String? v) {
    if (v == null || v.length < 6) return 'Password must be >= 6 chars';
    return null;
  }
}
