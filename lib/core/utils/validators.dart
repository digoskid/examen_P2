import '../constants/app_constants.dart';

/// Form field validators for contact name and phone number.
class ContactValidators {
  ContactValidators._();

  static final RegExp _nameRegExp = RegExp(r"^[a-zA-ZÀ-ÿ\u00f1\u00d1\s'\-\.]+$");
  static final RegExp _phoneAllowedChars = RegExp(r'^\+?[\d\s\-\(\)]+$');

  static String? validateName(String? value) {
    final String trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'El nombre es obligatorio.';
    }
    if (trimmed.length < AppConstants.minNameLength) {
      return 'El nombre debe tener al menos ${AppConstants.minNameLength} caracteres.';
    }
    if (trimmed.length > AppConstants.maxNameLength) {
      return 'El nombre no puede superar ${AppConstants.maxNameLength} caracteres.';
    }
    if (!_nameRegExp.hasMatch(trimmed)) {
      return 'Ingresa un nombre válido (solo letras y espacios).';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final String trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'El número telefónico es obligatorio.';
    }
    if (!_phoneAllowedChars.hasMatch(trimmed)) {
      return 'Ingresa un número telefónico válido.';
    }
    final String digitsOnly = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < AppConstants.minPhoneDigits ||
        digitsOnly.length > AppConstants.maxPhoneDigits) {
      return 'El número debe tener entre ${AppConstants.minPhoneDigits} y ${AppConstants.maxPhoneDigits} dígitos.';
    }
    return null;
  }
}
