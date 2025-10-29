// lib/src/shared/widgets/custom_checkbox_tile.dart
import 'package:flutter/material.dart';

/// Widget reutilizable para checkbox con diseño consistente
class CustomCheckboxTile extends StatelessWidget {
  /// Título principal del checkbox
  final String title;
  
  /// Subtítulo opcional
  final String? subtitle;
  
  /// Valor actual del checkbox
  final bool value;
  
  /// Callback cuando cambia el valor
  final void Function(bool?)? onChanged;
  
  /// Si el checkbox está habilitado
  final bool enabled;
  
  /// Posición del control
  final ListTileControlAffinity controlAffinity;

  const CustomCheckboxTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    this.onChanged,
    this.enabled = true,
    this.controlAffinity = ListTileControlAffinity.leading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.surface,
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: CheckboxListTile(
        title: Text(
          title,
          style: TextStyle(
            color: enabled 
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurface.withValues(alpha: 0.5),
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null 
            ? Text(
                subtitle!,
                style: TextStyle(
                  color: enabled
                      ? theme.colorScheme.onSurface.withValues(alpha: 0.6)
                      : theme.colorScheme.onSurface.withValues(alpha: 0.3),
                  fontSize: 12,
                ),
              )
            : null,
        value: value,
        onChanged: enabled ? onChanged : null,
        controlAffinity: controlAffinity,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        activeColor: theme.colorScheme.primary,
      ),
    );
  }
}