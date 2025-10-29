// lib/src/features/auth/core/utils/debouncer.dart
import 'dart:async';

/// Utilidad para implementar debounce en validaciones y búsquedas
class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  /// Ejecuta la función después del delay especificado
  /// Si se llama nuevamente antes de que termine el delay, cancela la ejecución anterior
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  /// Cancela cualquier ejecución pendiente
  void cancel() {
    _timer?.cancel();
  }

  /// Libera recursos
  void dispose() {
    _timer?.cancel();
  }
}

/// Callback type para funciones sin parámetros
typedef VoidCallback = void Function();