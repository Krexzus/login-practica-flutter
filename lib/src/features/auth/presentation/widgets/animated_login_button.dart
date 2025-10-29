// lib/src/features/auth/presentation/widgets/animated_login_button.dart
import 'package:flutter/material.dart';


class AnimatedLoginButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final String text;

  const AnimatedLoginButton({
    super.key,
    this.onPressed,
    required this.isLoading,
    required this.isEnabled,
    this.text = 'Login',
  });

  @override
  State<AnimatedLoginButton> createState() => _AnimatedLoginButtonState();
}

class _AnimatedLoginButtonState extends State<AnimatedLoginButton>
    with TickerProviderStateMixin {
  late AnimationController _borderAnimationController;
  late Animation<double> _borderAnimation;

  @override
  void initState() {
    super.initState();
    _borderAnimationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _borderAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _borderAnimationController,
      curve: Curves.linear,
    ));
  }

  @override
  void didUpdateWidget(AnimatedLoginButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading && !oldWidget.isLoading) {
      _borderAnimationController.repeat();
    } else if (!widget.isLoading && oldWidget.isLoading) {
      _borderAnimationController.stop();
      _borderAnimationController.reset();
    }
  }

  @override
  void dispose() {
    _borderAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: AnimatedBuilder(
        animation: _borderAnimation,
        builder: (context, child) {
          return CustomPaint(
            painter: widget.isLoading
                ? _LoadingBorderPainter(
                    progress: _borderAnimation.value,
                    color: Theme.of(context).colorScheme.primary,
                  )
                : null,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                backgroundColor: widget.isEnabled
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                foregroundColor: widget.isEnabled
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                elevation: widget.isEnabled ? 2 : 0,
                side: widget.isLoading
                    ? BorderSide(
                        color: Colors.transparent,
                        width: 2,
                      )
                    : null,
              ),
              onPressed: widget.isLoading || !widget.isEnabled ? null : widget.onPressed,
              child: widget.isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Signing in...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      widget.text,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _LoadingBorderPainter extends CustomPainter {
  final double progress;
  final Color color;

  _LoadingBorderPainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(1.5, 1.5, size.width - 3, size.height - 3),
      const Radius.circular(16),
    );

    final path = Path()..addRRect(rect);
    final pathMetrics = path.computeMetrics().first;
    final totalLength = pathMetrics.length;

    // Crear el efecto de línea que se mueve alrededor del borde
    final startDistance = (progress * totalLength) % totalLength;
    final endDistance = (startDistance + totalLength * 0.3) % totalLength;

    Path extractPath;
    if (endDistance > startDistance) {
      extractPath = pathMetrics.extractPath(startDistance, endDistance);
    } else {
      // Manejar el caso donde la línea cruza el punto de inicio
      final path1 = pathMetrics.extractPath(startDistance, totalLength);
      final path2 = pathMetrics.extractPath(0, endDistance);
      extractPath = Path()
        ..addPath(path1, Offset.zero)
        ..addPath(path2, Offset.zero);
    }

    // Crear gradiente para el efecto de desvanecimiento
    final gradient = LinearGradient(
      colors: [
        color.withValues(alpha: 0.3),
        color,
        color.withValues(alpha: 0.3),
      ],
      stops: const [0.0, 0.5, 1.0],
    );

    final gradientPaint = Paint()
      ..shader = gradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(extractPath, gradientPaint);
  }

  @override
  bool shouldRepaint(_LoadingBorderPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}