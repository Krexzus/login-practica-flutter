// lib/src/shared/widgets/custom_text_form_field.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Widget reutilizable para campos de texto con validación y estados avanzados
/// Implementa las mejores prácticas de UX y accesibilidad
class CustomTextFormField extends StatefulWidget {
  /// Etiqueta del campo
  final String label;
  
  /// Texto de ayuda/placeholder
  final String? hintText;
  
  /// Controlador del campo de texto
  final TextEditingController? controller;
  
  /// Función de validación
  final String? Function(String?)? validator;
  
  /// Callback cuando el texto cambia
  final void Function(String)? onChanged;
  
  /// Callback cuando se envía el campo
  final void Function(String)? onFieldSubmitted;
  
  /// Tipo de teclado
  final TextInputType keyboardType;
  
  /// Acción del botón de teclado
  final TextInputAction textInputAction;
  
  /// Nodo de foco
  final FocusNode? focusNode;
  
  /// Si el campo está habilitado
  final bool enabled;
  
  /// Si es un campo de contraseña
  final bool isPassword;
  
  /// Icono de sufijo personalizado
  final Widget? suffixIcon;
  
  /// Icono de prefijo
  final Widget? prefixIcon;
  
  /// Formateadores de entrada
  final List<TextInputFormatter>? inputFormatters;
  
  /// Número máximo de líneas
  final int maxLines;
  
  /// Si debe mostrar contador de caracteres
  final bool showCharacterCount;
  
  /// Longitud máxima del texto
  final int? maxLength;

  const CustomTextFormField({
    super.key,
    required this.label,
    this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.focusNode,
    this.enabled = true,
    this.isPassword = false,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.maxLines = 1,
    this.showCharacterCount = false,
    this.maxLength,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hasError = false;
  bool _isFocused = false;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode?.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    widget.focusNode?.removeListener(_onFocusChange);
    super.dispose();
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = widget.focusNode?.hasFocus ?? false;
      });
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return IconButton(
        icon: Icon(
          _isPasswordVisible 
              ? Icons.visibility_outlined 
              : Icons.visibility_off_outlined,
        ),
        onPressed: widget.enabled ? _togglePasswordVisibility : null,
        tooltip: _isPasswordVisible ? 'Hide password' : 'Show password',
      );
    }
    return widget.suffixIcon;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          enabled: widget.enabled,
          obscureText: widget.isPassword && !_isPasswordVisible,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          maxLines: widget.maxLines,
          maxLength: widget.showCharacterCount ? widget.maxLength : null,
          onFieldSubmitted: widget.onFieldSubmitted,
          style: TextStyle(
            color: widget.enabled 
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hintText,
            prefixIcon: widget.prefixIcon,
            suffixIcon: _buildSuffixIcon(),
            // Los estilos se toman del tema
            fillColor: widget.enabled 
                ? (_isFocused 
                    ? theme.colorScheme.surface
                    : theme.colorScheme.surface.withValues(alpha: 0.5))
                : theme.colorScheme.surface.withValues(alpha: 0.3),
            labelStyle: TextStyle(
              color: _isFocused 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            // Indicador visual de error
            enabledBorder: _hasError 
                ? theme.inputDecorationTheme.errorBorder
                : theme.inputDecorationTheme.enabledBorder,
          ),
          validator: (value) {
            final result = widget.validator?.call(value);
            // Actualizar estado de error después del frame
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _hasError = result != null;
                });
              }
            });
            return result;
          },
          onChanged: widget.onChanged,
        ),
        
        // Contador de caracteres personalizado si es necesario
        if (widget.showCharacterCount && widget.maxLength != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 12),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${widget.controller?.text.length ?? 0}/${widget.maxLength}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
      ],
    );
  }
}