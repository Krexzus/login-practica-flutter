// In lib/src/features/auth/application/login_state.dart

/// Clase base sellada para todos los estados de login
/// Mantiene isRememberMeChecked para persistir a través de todos los estados
sealed class LoginState {
  final bool isRememberMeChecked;
  
  const LoginState({required this.isRememberMeChecked});
  
  /// Getters comunes para todos los estados
  bool get isLoading => this is LoginLoading;
  bool get isSuccess => this is LoginSuccess;
  bool get isFailure => this is LoginFailure;
  bool get isInitial => this is LoginInitial;
}

/// Estado inicial del login
final class LoginInitial extends LoginState {
  const LoginInitial({super.isRememberMeChecked = false});
  
  /// Copia el estado manteniendo el valor de Remember Me
  LoginInitial copyWith({bool? isRememberMeChecked}) {
    return LoginInitial(
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }
}

/// Estado de carga durante el proceso de login
final class LoginLoading extends LoginState {
  const LoginLoading({required super.isRememberMeChecked});
}

/// Estado de éxito en el login
final class LoginSuccess extends LoginState {
  final String userEmail;
  
  const LoginSuccess({
    required this.userEmail,
    required super.isRememberMeChecked,
  });
}

/// Estado de fallo en el login
final class LoginFailure extends LoginState {
  final String errorMessage;
  
  const LoginFailure({
    required this.errorMessage,
    required super.isRememberMeChecked,
  });
}