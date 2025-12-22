Map<String, bool> passwordValidation(
  String password,
  String confirmPassword,
) {
  final bool hasMin = password.length >= 8;
  final bool hasUpper = RegExp(r'[A-Z]').hasMatch(password);
  final bool hasLower = RegExp(r'[a-z]').hasMatch(password);
  final bool hasDigit = RegExp(r'\d').hasMatch(password);
  final bool hasSpecial = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);

  final bool matches = confirmPassword.isNotEmpty && password == confirmPassword;

  return {
    'hasMin': hasMin,
    'hasUpper': hasUpper,
    'hasLower': hasLower,
    'hasDigit': hasDigit,
    'hasSpecial': hasSpecial,
    'matches': matches,
    'isValid':
        hasMin && hasUpper && hasLower && hasDigit && hasSpecial && matches,
  };
}

// Map<String, bool> emailValidation(String email) {
//   final bool isValid = RegExp(
//     r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$',
//   ).hasMatch(email.trim());

//   return {'isValid': isValid};
// }