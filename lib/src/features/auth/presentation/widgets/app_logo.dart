import 'package:flutter/material.dart';

/// Logo responsivo de la aplicación con diseño adaptativo
class AppLogo extends StatelessWidget {
  /// Tamaño base del logo (opcional)
  final double? size;
  
  /// Tamaño máximo permitido
  final double maxSize;
  
  /// Tamaño mínimo permitido
  final double minSize;

  const AppLogo({
    super.key,
    this.size,
    this.maxSize = 150,
    this.minSize = 80,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Calcular tamaño responsivo basado en el ancho de pantalla
    final responsiveSize = size ?? (screenWidth * 0.25).clamp(minSize, maxSize);
    
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: maxSize,
        maxHeight: maxSize,
        minWidth: minSize,
        minHeight: minSize,
      ),
      child: Container(
        height: responsiveSize,
        width: responsiveSize,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primary.withValues(alpha: 0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(responsiveSize / 4),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Icon(
          Icons.lock_person_rounded,
          size: responsiveSize * 0.5,
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}