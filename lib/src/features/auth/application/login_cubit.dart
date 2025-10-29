// In lib/src/features/auth/application/login_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';
import '../core/utils/form_validators.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginInitial());

  // Credenciales válidas según especificación
  static const String _validEmail = 'test@javerage.com';
  static const String _validPassword = 'secret4';

  /// Alterna el estado de "Recordarme" manteniendo el estado actual
  void toggleRememberMe(bool newValue) {
    switch (state) {
      case LoginInitial():
        emit((state as LoginInitial).copyWith(isRememberMeChecked: newValue));
      case LoginLoading():
        // No permitir cambios durante carga
        break;
      case LoginSuccess():
        emit(LoginSuccess(
          userEmail: (state as LoginSuccess).userEmail,
          isRememberMeChecked: newValue,
        ));
      case LoginFailure():
        emit(LoginFailure(
          errorMessage: (state as LoginFailure).errorMessage,
          isRememberMeChecked: newValue,
        ));
    }
  }

  /// Ejecuta el proceso de login con validación específica
  Future<void> login(String email, String password) async {
    // Validación previa usando los validadores centralizados
    final emailError = FormValidators.validateEmail(email);
    final passwordError = FormValidators.validatePassword(password);
    
    if (emailError != null || passwordError != null) {
      emit(LoginFailure(
        errorMessage: 'Por favor verifica tu email y contraseña',
        isRememberMeChecked: state.isRememberMeChecked,
      ));
      return;
    }

    // Emitir estado de carga
    emit(LoginLoading(isRememberMeChecked: state.isRememberMeChecked));

    try {
      // Simular llamada de red
      await Future.delayed(const Duration(seconds: 2));
      
      // Validación específica de credenciales
      if (email.trim().toLowerCase() == _validEmail.toLowerCase() && 
          password == _validPassword) {
        // Login exitoso
        emit(LoginSuccess(
          userEmail: email.trim(),
          isRememberMeChecked: state.isRememberMeChecked,
        ));
      } else {
        // Credenciales inválidas
        emit(LoginFailure(
          errorMessage: 'Credenciales inválidas. Inténtalo de nuevo.',
          isRememberMeChecked: state.isRememberMeChecked,
        ));
      }
    } catch (e) {
      // Error inesperado
      emit(LoginFailure(
        errorMessage: 'Ocurrió un error inesperado. Inténtalo de nuevo.',
        isRememberMeChecked: state.isRememberMeChecked,
      ));
    }
  }

  /// Resetea el estado a inicial manteniendo Remember Me si está activo
  void resetToInitial() {
    emit(LoginInitial(isRememberMeChecked: state.isRememberMeChecked));
  }

  /// Limpia completamente el estado (útil para logout)
  void clearState() {
    emit(const LoginInitial());
  }
}