// lib/src/features/auth/core/utils/form_validators.dart
class FormValidators {
  // RegExp balanceada y robusta para validación de email
  static final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9_+&*-]+(?:\.[a-zA-Z0-9_+&*-]+)*@(?:[a-zA-Z0-9-]+\.)+[a-zA-Z]{2,7}$',
  );

  // RegExp para contraseña segura (al menos 1 mayúscula, 1 minúscula, 1 número)
  static final RegExp _passwordRegExp = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d@$!%*?&]{6,}$',
  );

  /// Valida formato de email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final trimmedValue = value.trim();
    if (trimmedValue.isEmpty) {
      return 'Email cannot be empty';
    }
    
    if (!_emailRegExp.hasMatch(trimmedValue)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  /// Valida contraseña con criterios de seguridad
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    if (value.length > 128) {
      return 'Password must be less than 128 characters';
    }
    
    // Validación opcional más estricta (comentada por defecto)
    // if (!_passwordRegExp.hasMatch(value)) {
    //   return 'Password must contain at least one uppercase letter, one lowercase letter, and one number';
    // }
    
    return null;
  }

  /// Verifica si un email es válido (para uso en estado)
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    return _emailRegExp.hasMatch(email.trim());
  }

  /// Verifica si una contraseña es válida (para uso en estado)
  static bool isValidPassword(String password) {
    if (password.isEmpty) return false;
    return password.length >= 6 && password.length <= 128;
  }

  /// Verifica si ambos campos son válidos
  static bool isValidLoginForm(String email, String password) {
    return isValidEmail(email) && isValidPassword(password);
  }
}