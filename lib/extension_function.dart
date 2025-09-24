

extension StringValidator on String {
  /// Validates common email formats (2..7 TLD).
  bool isValidEmail() {
    final pattern = r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$';
    return RegExp(pattern).hasMatch(trim());
  }

  /// Only digits
  bool isNumeric() => RegExp(r'^\d+$').hasMatch(trim());
}
